package esevai

import com.esevai.ESevaiShop
import com.esevai.Role
import com.esevai.User
import com.esevai.UserRole
import com.esevai.UserService

class BootStrap {

    UserService userService

    def init = { servletContext ->
        User.withTransaction {
            // 1. Seed Core E-Sevai Portal Roles (Admin, Shop Owner, Employee)
            Role adminRole = Role.findByName('ADMIN') ?: new Role(name: 'ADMIN', authority: 'ROLE_ADMIN', description: 'System Administrator').save(flush: true, failOnError: true)
            Role ownerRole = Role.findByName('USER') ?: new Role(name: 'USER', authority: 'ROLE_USER', description: 'E-Sevai Shop Owner').save(flush: true, failOnError: true)
            Role employeeRole = Role.findByName('CUSTOMER') ?: new Role(name: 'CUSTOMER', authority: 'ROLE_CUSTOMER', description: 'Shop Staff / Employee').save(flush: true, failOnError: true)

            // 2. Seed Default Approved E-Sevai Shop
            ESevaiShop demoShop = ESevaiShop.findByShopCode('SHOP-00101') ?: new ESevaiShop(
                shopName: 'Chennai Central E-Sevai Maiyam',
                shopCode: 'SHOP-00101',
                ownerName: 'K. Senthil Nathan',
                licenseNumber: 'TN-ESEVAI-2024-001',
                address: '12, Anna Salai, Guindy, Chennai',
                city: 'Chennai',
                district: 'Chennai',
                state: 'Tamil Nadu',
                pincode: '600032',
                contactEmail: 'owner@esevai.com',
                contactMobile: '9876543210',
                subscriptionPlan: 'STANDARD',
                subscriptionStatus: 'ACTIVE',
                approvalStatus: 'APPROVED'
            ).save(flush: true, failOnError: true)

            // 3. Seed System Administrator Account
            User admin = User.findByUsername('admin')
            if (!admin) {
                admin = new User(
                    username: 'admin',
                    fullName: 'Portal Administrator',
                    email: 'admin@esevai.gov.in',
                    mobile: '9876543210',
                    passwordHash: userService.hashPassword('Admin@123'),
                    status: 'ACTIVE',
                    userType: 'ADMIN',
                    isProfileCompleted: true,
                    failedLoginAttempts: 0
                ).save(flush: true, failOnError: true)
                admin.addToRoles(adminRole)
                admin.save(flush: true)
                UserRole.create(admin, adminRole, true)
            }

            // 4. Seed E-Sevai Shop Owner (USER role)
            User owner = User.findByUsername('owner@esevai.com')
            if (!owner) {
                owner = new User(
                    username: 'owner@esevai.com',
                    fullName: 'K. Senthil Nathan (Shop Owner)',
                    email: 'owner@esevai.com',
                    mobile: '9876543210',
                    passwordHash: userService.hashPassword('Owner@123'),
                    status: 'ACTIVE',
                    userType: 'USER', // Shop Owner
                    shop: demoShop,
                    isProfileCompleted: true,
                    failedLoginAttempts: 0
                ).save(flush: true, failOnError: true)
                owner.addToRoles(ownerRole)
                owner.save(flush: true)
                UserRole.create(owner, ownerRole, true)
            }

            // 5. Seed Shop Employee (CUSTOMER role)
            User employee = User.findByUsername('employee@esevai.com')
            if (!employee) {
                employee = new User(
                    username: 'employee@esevai.com',
                    fullName: 'R. Rajesh (Shop Operator)',
                    email: 'employee@esevai.com',
                    mobile: '9840123456',
                    passwordHash: userService.hashPassword('Employee@123'),
                    status: 'ACTIVE',
                    userType: 'CUSTOMER', // Shop Employee
                    shop: demoShop,
                    isProfileCompleted: true,
                    failedLoginAttempts: 0
                ).save(flush: true, failOnError: true)
                employee.addToRoles(employeeRole)
                employee.save(flush: true)
                UserRole.create(employee, employeeRole, true)
            }

            println "\n" + "=" * 70
            println "[E-SEVAI PORTAL] BootStrap Seed Completed Successfully"
            println "1. Admin Account     : admin / Admin@123 [Role: ADMIN]"
            println "2. Shop Owner Account: owner@esevai.com / Owner@123 [Role: USER]"
            println "3. Employee Account  : employee@esevai.com / Employee@123 [Role: CUSTOMER]"
            println "Target Database      : esevai_db (MySQL)"
            println "=" * 70 + "\n"
        }
    }

    def destroy = {
    }
}
