package com.esevai

class AuthController {

    AuthService authService
    UserService userService
    EmailService emailService

    def login() {
        if (session.loggedInUser) {
            redirect(controller: 'home', action: 'dashboard')
            return
        }
        render(view: '/auth/login')
    }

    def authenticate() {
        String identifier = params.identifier ?: params.username
        String password = params.password
        String ipAddress = request.remoteAddr
        String userAgent = request.getHeader('User-Agent')

        Map result = authService.authenticate(identifier, password, ipAddress, userAgent)

        if (result.success) {
            User user = result.user

            // Check if OTP is mandated (e.g. from 5-min inactivity timeout or 2FA)
            boolean isTimeout = (params.fromInactivity == 'true') || (params.timeoutUid && (params.timeoutUid as String) == (user.id as String))
            boolean requiresOtp = (user.requireOtpOnLogin == true) || isTimeout || (user.twoFactorEnabled == true)

            if (requiresOtp) {
                String otp = String.format('%06d', new Random().nextInt(900000) + 100000)
                User.withTransaction {
                    User u = User.get(user.id)
                    if (u) {
                        u.requireOtpOnLogin = true
                        u.loginOtp = otp
                        u.loginOtpExpiry = new Date(System.currentTimeMillis() + 10 * 60 * 1000)
                        u.save(flush: true)
                    }
                }

                session.pendingOtpUserId = user.id

                if (user.email) {
                    try {
                        emailService.sendOtpEmail(user.email, otp)
                    } catch (Exception ignored) {}
                }

                String reasonMsg = (user.twoFactorEnabled == true) ? 
                    "Two-Factor Authentication: Enter the 6-digit OTP code sent to verify identity. (Demo OTP: ${otp})" : 
                    "Session timeout security check: Enter the 6-digit OTP code sent to verify identity. (Demo OTP: ${otp})"
                flash.message = reasonMsg
                redirect(action: 'verifyLoginOtp')
                return
            }

            completeLogin(user)
        } else {
            flash.error = result.message
            redirect(action: 'login')
        }
    }

    def verifyLoginOtp() {
        Long userId = session.pendingOtpUserId as Long
        if (!userId) {
            redirect(action: 'login')
            return
        }
        User user = User.get(userId)
        if (!user) {
            redirect(action: 'login')
            return
        }
        render(view: '/auth/verifyLoginOtp', model: [user: user])
    }

    def processLoginOtp() {
        Long userId = session.pendingOtpUserId as Long
        if (!userId) {
            flash.error = 'Login session expired. Please log in again.'
            redirect(action: 'login')
            return
        }

        User user = User.get(userId)
        if (!user) {
            flash.error = 'User account not found.'
            redirect(action: 'login')
            return
        }

        String enteredOtp = params.otp?.trim()
        if (!enteredOtp) {
            flash.error = 'Please enter the 6-digit OTP code.'
            redirect(action: 'verifyLoginOtp')
            return
        }

        if (user.loginOtpExpiry && user.loginOtpExpiry.before(new Date())) {
            flash.error = 'The OTP code has expired. Please log in again to generate a new verification code.'
            redirect(action: 'login')
            return
        }

        if (user.loginOtp != enteredOtp) {
            flash.error = 'Invalid OTP code. Please enter the correct 6-digit code.'
            redirect(action: 'verifyLoginOtp')
            return
        }

        User.withTransaction {
            User u = User.get(user.id)
            if (u) {
                u.requireOtpOnLogin = false
                u.loginOtp = null
                u.loginOtpExpiry = null
                u.save(flush: true)
            }
        }
        session.removeAttribute('pendingOtpUserId')
        completeLogin(user)
    }

    def resendLoginOtp() {
        Long userId = session.pendingOtpUserId as Long
        if (!userId) {
            flash.error = 'Session expired. Please log in again.'
            redirect(action: 'login')
            return
        }
        User user = User.get(userId)
        if (!user) {
            flash.error = 'User account not found.'
            redirect(action: 'login')
            return
        }

        String otp = String.format('%06d', new Random().nextInt(900000) + 100000)
        User.withTransaction {
            User u = User.get(user.id)
            if (u) {
                u.loginOtp = otp
                u.loginOtpExpiry = new Date(System.currentTimeMillis() + 10 * 60 * 1000)
                u.save(flush: true)
            }
        }

        if (user.email) {
            try {
                emailService.sendOtpEmail(user.email, otp)
            } catch (Exception ignored) {}
        }

        flash.message = "A fresh 6-digit verification code has been dispatched. (Demo OTP: ${otp})"
        redirect(action: 'verifyLoginOtp')
    }

    private void completeLogin(User user) {
        session.loggedInUser = user
        session.isAdmin = user.isAdmin()
        session.isShopOwner = user.isShopOwner()
        session.isEmployee = user.isEmployee()
        session.userType = user.userType
        session.shop = user.shop
        session.lastActiveTime = System.currentTimeMillis()

        flash.message = "Welcome back, ${user.fullName ?: user.username}!"
        redirect(controller: 'home', action: 'dashboard')
    }

    def setPassword() {
        String token = params.token?.trim()
        if (!token) {
            flash.error = 'Invalid activation link. Please register or request a new link.'
            redirect(action: 'login')
            return
        }

        User user = User.findByActivationToken(token)
        if (!user) {
            flash.error = 'The activation link is invalid or has already been used. Please log in.'
            redirect(action: 'login')
            return
        }

        if (user.activationTokenExpiry && user.activationTokenExpiry.before(new Date())) {
            flash.error = 'The activation link has expired. Please register again.'
            redirect(controller: 'user', action: 'register')
            return
        }

        render(view: '/auth/setPassword', model: [token: token, user: user])
    }

    def processSetPassword() {
        String token = params.token?.trim()
        String password = params.password?.toString()
        String confirmPassword = params.confirmPassword?.toString()

        if (!token || !password) {
            flash.error = 'Please provide a password.'
            redirect(action: 'setPassword', params: [token: token])
            return
        }

        if (password.length() < 8) {
            flash.error = 'Password must contain at least 8 characters.'
            redirect(action: 'setPassword', params: [token: token])
            return
        }

        if (password != confirmPassword) {
            flash.error = 'Passwords do not match.'
            redirect(action: 'setPassword', params: [token: token])
            return
        }

        User user = User.findByActivationToken(token)
        if (!user) {
            flash.error = 'Invalid or expired activation link.'
            redirect(action: 'login')
            return
        }

        User.withTransaction {
            user.passwordHash = userService.hashPassword(password)
            user.activationToken = null
            user.activationTokenExpiry = null
            user.status = 'ACTIVE'
            user.save(flush: true)
        }

        flash.message = 'Your password has been configured and your account is now activated! Please login.'
        redirect(action: 'login')
    }

    def forgotPassword() {
        render(view: '/auth/forgotPassword')
    }

    def sendPasswordResetOtp() {
        String email = params.email?.trim()?.toLowerCase()
        if (!email) {
            flash.error = 'Please enter your registered email address.'
            redirect(action: 'forgotPassword')
            return
        }

        User user = User.findByEmail(email)
        if (!user) {
            flash.error = 'No registered account found with this email address.'
            redirect(action: 'forgotPassword')
            return
        }

        String otp = String.format('%06d', new Random().nextInt(900000) + 100000)
        User.withTransaction {
            user.loginOtp = otp
            user.loginOtpExpiry = new Date(System.currentTimeMillis() + 10 * 60 * 1000)
            user.save(flush: true)
        }

        try {
            emailService.sendOtpEmail(email, otp)
        } catch (Exception ignored) {}

        flash.message = "A 6-digit password recovery code has been sent. (Demo OTP: ${otp})"
        render(view: '/auth/forgotPassword', model: [otpSent: true, email: email])
    }

    def resetPasswordWithOtp() {
        String email = params.email?.trim()?.toLowerCase()
        String otp = params.otp?.trim()
        String newPassword = params.newPassword?.toString()
        String confirmPassword = params.confirmPassword?.toString()

        User user = User.findByEmail(email)
        if (!user || user.loginOtp != otp || (user.loginOtpExpiry && user.loginOtpExpiry.before(new Date()))) {
            flash.error = 'Invalid or expired verification code.'
            render(view: '/auth/forgotPassword', model: [otpSent: true, email: email])
            return
        }

        if (!newPassword || newPassword.length() < 8 || newPassword != confirmPassword) {
            flash.error = 'Password must be at least 8 characters and match confirm password.'
            render(view: '/auth/forgotPassword', model: [otpSent: true, email: email])
            return
        }

        User.withTransaction {
            user.passwordHash = userService.hashPassword(newPassword)
            user.loginOtp = null
            user.loginOtpExpiry = null
            user.save(flush: true)
        }

        flash.message = 'Password has been successfully updated! Please log in.'
        redirect(action: 'login')
    }

    def logout() {
        User loggedUser = session.loggedInUser as User
        if (loggedUser) {
            try {
                new AuditLog(
                    user: loggedUser,
                    action: 'USER_LOGOUT',
                    entityName: 'User',
                    entityId: loggedUser.id,
                    details: "User [${loggedUser.username}] logged out.",
                    ipAddress: request.remoteAddr
                ).save(flush: true)
            } catch (Exception ignored) {}
        }
        session.invalidate()
        flash.message = 'You have been safely logged out.'
        redirect(action: 'login')
    }
}
