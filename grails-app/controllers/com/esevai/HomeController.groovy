package com.esevai

class HomeController {

    def index() {
        render(view: '/home/index', model: [
            loggedInUser: session.loggedInUser
        ])
    }

    def dashboard() {
        User user = session.loggedInUser as User
        if (!user) {
            redirect(controller: 'auth', action: 'login')
            return
        }

        [
            user: user,
            shop: user.shop,
            roleTitle: user.isAdmin() ? 'Administrator' : (user.isShopOwner() ? 'E-Sevai Shop Owner' : 'Shop Staff / Employee')
        ]
    }

    def about() {
        [title: 'About E-Sevai Portal']
    }

    def contact() {
        [title: 'Contact Support - E-Sevai Portal']
    }
}
