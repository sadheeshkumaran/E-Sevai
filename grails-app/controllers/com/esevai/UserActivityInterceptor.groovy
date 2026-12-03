package com.esevai

class UserActivityInterceptor {

    int order = HIGHEST_PRECEDENCE + 100

    UserActivityInterceptor() {
        matchAll()
            .excludes(uri: '/assets/**')
            .excludes(uri: '/**/favicon.ico')
            .excludes(uri: '/**/js/**')
            .excludes(uri: '/**/css/**')
            .excludes(uri: '/**/images/**')
            .excludes(uri: '/**/webjars/**')
    }

    boolean before() {
        User loggedUser = session.loggedInUser as User
        if (loggedUser) {
            String uri = request.forwardURI ?: request.requestURI ?: ''
            if (!uri.startsWith('/logout') && !uri.startsWith('/auth') && !uri.startsWith('/verify-otp')) {
                Long lastActive = session.lastActiveTime as Long
                long now = System.currentTimeMillis()
                // 5-minute inactivity session timeout
                if (lastActive != null && (now - lastActive > 5 * 60 * 1000)) {
                    if (loggedUser.id) {
                        try {
                            User.withTransaction {
                                User u = User.get(loggedUser.id)
                                if (u) {
                                    u.requireOtpOnLogin = true
                                    u.save(flush: true)
                                }
                            }
                        } catch (Exception ignored) {}
                    }
                    session.invalidate()
                    flash.error = 'You were logged out due to 5 minutes of inactivity. Please verify OTP to sign back in.'
                    redirect(controller: 'auth', action: 'login', params: [timeout: 'inactivity', uid: loggedUser.id])
                    return false
                }
                session.lastActiveTime = now
            }
        }

        return checkRoutePermission()
    }

    private boolean checkRoutePermission() {
        String uri = request.forwardURI ?: request.requestURI ?: ''
        if (!uri || uri == '/' || uri.startsWith('/login') || uri.startsWith('/logout') ||
            uri.startsWith('/register') || uri.startsWith('/auth') || uri.startsWith('/about') ||
            uri.startsWith('/contact') || uri.startsWith('/verify-otp') || uri.startsWith('/set-password') ||
            uri.startsWith('/forgot-password') || uri.startsWith('/assets') || uri.contains('/static')) {
            return true
        }

        User user = session.loggedInUser as User
        if (!user) {
            flash.error = 'Please log in to continue.'
            redirect(controller: 'auth', action: 'login')
            return false
        }

        return true
    }

    boolean after() {
        trackUserActivity()
        true
    }

    private void trackUserActivity() {
        try {
            String uri = request.forwardURI ?: request.requestURI
            if (!uri || uri.startsWith('/assets') || uri.endsWith('.ico') || uri.endsWith('.css') || uri.endsWith('.js') || uri.endsWith('.png') || uri.endsWith('.jpg')) {
                return
            }

            if (uri.startsWith('/auth/authenticate') || uri.startsWith('/auth/login') || uri == '/login' || uri == '/logout') {
                return
            }

            User currentUser = session.loggedInUser as User
            AuditLog.withNewTransaction {
                new AuditLog(
                    user: currentUser?.id ? User.get(currentUser.id) : null,
                    action: 'PAGE_VIEW',
                    entityName: controllerName ?: 'Portal',
                    uri: uri,
                    httpMethod: request.method ?: 'GET',
                    details: "${currentUser ? (currentUser.fullName ?: currentUser.username) : 'Guest'} accessed ${uri}",
                    ipAddress: request.remoteAddr ?: '127.0.0.1'
                ).save(flush: true)
            }
        } catch (Exception ignored) {}
    }
}
