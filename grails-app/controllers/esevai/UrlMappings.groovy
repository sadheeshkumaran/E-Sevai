package esevai

class UrlMappings {

    static mappings = {
        "/$namespace/$controller/$action?/$id?(.$format)?" {}
        "/$controller/$action?/$id?(.$format)?" {
            constraints {
                // apply constraints here
            }
        }

        "/"(controller: 'home', action: 'index')
        "/dashboard"(controller: 'home', action: 'dashboard')
        "/about"(controller: 'home', action: 'about')
        "/contact"(controller: 'home', action: 'contact')
        "/login"(controller: 'auth', action: 'login')
        "/logout"(controller: 'auth', action: 'logout')
        "/forgot-password"(controller: 'auth', action: 'forgotPassword')
        "/verify-otp"(controller: 'auth', action: 'verifyLoginOtp')
        "/inactivity-logout"(controller: 'auth', action: 'inactivityLogout')
        "/register"(controller: 'user', action: 'register')
        "/set-password"(controller: 'auth', action: 'setPassword')
        "/profile"(controller: 'user', action: 'profile')
        "/profile-wizard"(controller: 'user', action: 'profileWizard')
        "/settings"(controller: 'user', action: 'settings')

        "500"(view: '/error')
        "404"(view: '/notFound')
    }
}
