<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title><g:layoutTitle default="E-Sevai Portal | Citizen Services"/></title>
    <asset:link rel="icon" href="favicon.ico" type="image/x-ico"/>
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"/>
    <asset:stylesheet src="application.css"/>

    <script>
        (function() {
            var savedTheme = localStorage.getItem('gms_theme') || '${session.themePreference == "LIGHT" || session.loggedInUser?.themePreference == "LIGHT" ? "light" : "dark"}';
            if (savedTheme === 'light') {
                document.documentElement.setAttribute('data-theme', 'light');
            } else {
                document.documentElement.setAttribute('data-theme', 'dark');
            }
            var sessionLang = '${session.preferredLanguage ?: (session.loggedInUser?.preferredLanguage ?: "")}';
            var localLang = localStorage.getItem('gms_locale');
            var activeLang = sessionLang || localLang || 'en';
            window.APP_LOCALE = activeLang;
            localStorage.setItem('gms_locale', activeLang);
            document.documentElement.setAttribute('lang', activeLang);

            var sessionTz = '${session.userTimezone ?: (session.loggedInUser?.timezone ?: "")}';
            var localTz = localStorage.getItem('gms_timezone');
            var activeTz = sessionTz || localTz || 'Asia/Kolkata';
            window.APP_TIMEZONE = activeTz;
            localStorage.setItem('gms_timezone', activeTz);
        })();
    </script>

    <style>
        :root {
            --dash-bg: #071324;
            --dash-surface: #0c1e38;
            --dash-surface-hover: #102749;
            --dash-border: #16325c;
            --dash-text: #f1f5f9;
            --dash-muted: #8ba2c4;
            --page-bg: #071324;
        }

        body {
            background-color: #071324 !important;
            color: #f1f5f9 !important;
        }

        /* Light Theme Dynamic Styles */
        html[data-theme="light"] {
            --dash-bg: #f8fafc;
            --dash-surface: #ffffff;
            --dash-surface-hover: #f1f5f9;
            --dash-border: #cbd5e1;
            --dash-text: #0f172a;
            --dash-muted: #64748b;
            --page-bg: #f8fafc;
        }

        html[data-theme="light"] body {
            background-color: #f8fafc !important;
            color: #0f172a !important;
        }

        html[data-theme="light"] .site-header {
            background: #ffffff !important;
            border-bottom: 1px solid #cbd5e1 !important;
        }

        html[data-theme="light"] .app-universal-sidebar {
            background: #ffffff !important;
            border-right: 1px solid #cbd5e1 !important;
        }

        html[data-theme="light"] .site-footer {
            background: #ffffff !important;
            border-top: 1px solid #cbd5e1 !important;
            color: #64748b !important;
        }

        html[data-theme="light"] .dash-nav-item a {
            color: #475569 !important;
        }

        html[data-theme="light"] .dash-nav-item a:hover,
        html[data-theme="light"] .dash-nav-item a.active {
            background: rgba(37, 99, 235, 0.1) !important;
            color: #2563eb !important;
        }

        html[data-theme="light"] .profile-card,
        html[data-theme="light"] .profile-summary-card,
        html[data-theme="light"] .settings-card,
        html[data-theme="light"] .bank-main-card,
        html[data-theme="light"] .profile-action-bar,
        html[data-theme="light"] .settings-action-bar {
            background: #ffffff !important;
            border-color: #cbd5e1 !important;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.06) !important;
        }

        html[data-theme="light"] .summary-user-name,
        html[data-theme="light"] .settings-card-title,
        html[data-theme="light"] .profile-card-header span,
        html[data-theme="light"] .bank-card-header span,
        html[data-theme="light"] .verified-headline {
            color: #0f172a !important;
        }

        /* Executive Theme Custom Scrollbar (Cross-Browser Theme-Matched) */
        html {
            scrollbar-width: thin;
            scrollbar-color: #1e3a5f #071324;
        }

        ::-webkit-scrollbar {
            width: 8px;
            height: 8px;
        }

        ::-webkit-scrollbar-track {
            background: #071324 !important;
        }

        ::-webkit-scrollbar-thumb {
            background: #1e3a5f !important;
            border-radius: 6px;
            border: 2px solid #071324 !important;
        }

        ::-webkit-scrollbar-thumb:hover {
            background: #2563eb !important;
        }

        ::-webkit-scrollbar-corner {
            background: #071324 !important;
        }

        * {
            scrollbar-width: thin;
            scrollbar-color: #1e3a5f #071324;
        }

        .site-header {
            background: #091a33 !important;
            border-bottom: 1px solid #16325c !important;
        }

        .main-nav a {
            color: #94a3b8 !important;
            transition: color 0.15s;
        }
        .main-nav a:hover, .main-nav a.active {
            color: #ffffff !important;
        }
        .main-nav a.active {
            border-bottom: 2.5px solid #2563eb !important;
            padding-bottom: 4px !important;
        }
        .main-nav a.active::after {
            display: none !important;
            content: none !important;
        }

        .site-footer {
            background: #091a33 !important;
            border-top: 1px solid #16325c !important;
            color: #94a3b8 !important;
        }
        .site-footer a {
            color: #94a3b8 !important;
        }
        .site-footer a:hover {
            color: #ffffff !important;
        }

        /* Floating Modern Auto-dismiss Notification Toast */
        .flash-container {
            position: fixed !important;
            top: 86px !important;
            right: 24px !important;
            z-index: 999999 !important;
            max-width: 480px !important;
            display: flex !important;
            flex-direction: column !important;
            gap: 10px !important;
            pointer-events: none !important;
        }
        .flash-alert {
            pointer-events: auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            padding: 12px 18px;
            border-radius: 10px;
            font-size: 13.5px;
            font-weight: 600;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.45);
            animation: flashSlideIn 0.35s cubic-bezier(0.16, 1, 0.3, 1) forwards;
        }
        @keyframes flashSlideIn {
            from { opacity: 0; transform: translateY(-16px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .flash-success {
            background: #064e3b !important;
            border: 1px solid #10b981 !important;
            color: #ecfdf5 !important;
        }
        .flash-danger {
            background: #7f1d1d !important;
            border: 1px solid #ef4444 !important;
            color: #fef2f2 !important;
        }
        .flash-close-btn {
            background: transparent;
            border: none;
            color: inherit;
            font-size: 20px;
            line-height: 1;
            cursor: pointer;
            opacity: 0.8;
            padding: 0 4px;
        }
        .flash-close-btn:hover {
            opacity: 1;
        }

        /* Universal Back Button for Sub-pages */
        .subpage-back-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(255, 255, 255, 0.05);
            color: #94a3b8;
            border: 1px solid #16325c;
            padding: 6px 14px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.15s ease;
            margin-bottom: 16px;
        }
        .subpage-back-btn:hover {
            background: rgba(255, 255, 255, 0.1);
            color: #ffffff;
            border-color: #2563eb;
        }

        /* Top Header User Profile Dropdown (Strictly Vertical Stack) */
        .global-user-dropdown-wrap {
            position: relative;
        }
        .global-dropdown-menu {
            position: absolute;
            right: 0;
            top: calc(100% + 8px);
            background: #0c1e38 !important;
            border: 1px solid #16325c !important;
            border-radius: 12px !important;
            box-shadow: 0 12px 36px rgba(0, 0, 0, 0.6) !important;
            width: 230px !important;
            z-index: 99999 !important;
            overflow: hidden !important;
            padding: 6px 0 !important;
            display: none;
            flex-direction: column !important;
        }
        .global-dropdown-menu.show {
            display: flex !important;
            flex-direction: column !important;
        }
        .global-dd-item {
            display: flex !important;
            flex-direction: row !important;
            align-items: center !important;
            width: 100% !important;
            box-sizing: border-box !important;
            gap: 12px !important;
            padding: 10px 18px !important;
            font-size: 13.5px !important;
            color: #cbd5e1 !important;
            text-decoration: none !important;
            transition: background 0.15s, color 0.15s !important;
            white-space: nowrap !important;
            cursor: pointer !important;
        }
        .global-dd-item:hover {
            background: rgba(37, 99, 235, 0.2) !important;
            color: #ffffff !important;
        }
        .global-dd-item i {
            font-size: 16px !important;
            color: #38bdf8 !important;
            width: 20px !important;
            text-align: center !important;
            flex-shrink: 0 !important;
        }

        /* Sidebar Top Section & Toggle Button */
        .sidebar-top-section {
            display: flex;
            flex-direction: column;
            gap: 4px;
        }
        .sidebar-toggle-header {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            width: 100%;
            margin-bottom: 2px;
            padding: 0 2px;
            box-sizing: border-box;
        }
        .btn-sidebar-toggle {
            background: #0c1e38;
            border: 1px solid #16325c;
            color: #cbd5e1;
            border-radius: 6px;
            width: 28px;
            height: 28px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s ease;
            padding: 0;
        }
        .btn-sidebar-toggle i {
            font-size: 16px;
            line-height: 1;
        }
        .btn-sidebar-toggle:hover {
            background: rgba(37, 99, 235, 0.2);
            border-color: #2563eb;
            color: #ffffff;
        }

        /* Universal App Layout: Lock sidebar & container so they remain 100% STILL (No up/down movement) */
        .site-main.app-logged-in-main {
            overflow: hidden !important;
        }
        .app-universal-container {
            width: 100% !important;
            height: 100% !important;
            overflow: hidden !important;
        }
        .app-universal-sidebar {
            overflow: hidden !important;
            overflow-y: hidden !important;
            overscroll-behavior: contain !important;
            user-select: none;
            scrollbar-width: none !important;
            -ms-overflow-style: none !important;
        }
        .app-universal-sidebar::-webkit-scrollbar {
            display: none !important;
            width: 0 !important;
            height: 0 !important;
            background: transparent !important;
        }
        .app-main-canvas {
            flex: 1 !important;
            min-width: 0 !important;
            height: 100% !important;
            overflow-y: auto !important;
            overflow-x: hidden !important;
            overscroll-behavior-y: contain !important;
        }

        /* Responsive sidebar scaling for lower height screens (e.g. 768p displays) */
        @media (max-height: 750px) {
            .app-universal-sidebar {
                padding: 6px 6px !important;
            }
            .dash-nav-item a {
                padding: 5px 8px !important;
                font-size: 12px !important;
            }
            .sidebar-badge-box {
                padding: 4px 6px !important;
                margin-top: 4px !important;
            }
            .sidebar-badge-box h5 {
                font-size: 10.5px !important;
                margin: 2px 0 !important;
            }
            .sidebar-badge-box p {
                display: none !important;
            }
        }

        /* Collapsed Sidebar */
        .app-universal-sidebar.collapsed {
            width: 64px !important;
        }
        .app-universal-sidebar.collapsed .sidebar-toggle-header {
            justify-content: center !important;
            padding: 0 !important;
        }
        .app-universal-sidebar.collapsed .sidebar-text,
        .app-universal-sidebar.collapsed .sidebar-badge-box {
            display: none !important;
        }
        .app-universal-sidebar.collapsed .dash-nav-item a {
            justify-content: center !important;
            padding: 10px 0 !important;
        }
    </style>
    <g:layoutHead/>
</head>

<body>
<header class="site-header">
    <div class="nav-wrap">
        <a class="brand" href="${createLink(uri: session.loggedInUser ? '/dashboard' : '/')}" aria-label="E-Sevai Portal home">
            <img src="${resource(dir: 'images', file: 'app-logo.png')}" alt="Logo" style="height: 52px; width: 52px; object-fit: contain; flex-shrink: 0; background: transparent; padding: 0;" />
            <div>
                <div class="brand-name">E-Sevai Portal</div>
                <div class="brand-sub">Management System</div>
                <span class="eyebrow">FAIR â€¢ TRANSPARENT â€¢ ACCOUNTABLE</span>
            </div>
        </a>

        <g:if test="${!session.loggedInUser}">
            <nav class="main-nav" aria-label="Main navigation">
                <a class="${request.forwardURI == '/' || request.forwardURI == '/home' || request.forwardURI.endsWith('/index') ? 'active' : ''}" href="${createLink(uri: '/')}">Home</a>
                <a class="${request.forwardURI == '/about' ? 'active' : ''}" href="${createLink(uri: '/about')}">About</a>
                <a class="${request.forwardURI == '/contact' ? 'active' : ''}" href="${createLink(uri: '/contact')}">Contact</a>
            </nav>
        </g:if>
        <g:else>
            <!-- Clean Header Center: No horizontal menu bar; reserved for announcements / ads -->
            <div class="header-ad-center-space" style="flex: 1; text-align: center; color: #64748b; font-size: 12px;"></div>
        </g:else>

        <div class="nav-actions">
            <g:if test="${!session.loggedInUser}">
                <a class="btn-nav-outline" href="${createLink(uri: '/login')}">
                    <i class="bi bi-person-fill"></i> Login
                </a>
                <a class="btn-nav-primary" href="${createLink(uri: '/register')}">
                    <i class="bi bi-card-checklist"></i> Register
                </a>
            </g:if>
            <g:else>
                <!-- Notification Bell Drawer Trigger -->
                <a href="javascript:void(0)" onclick="if(typeof openNotificationDrawer === 'function'){openNotificationDrawer();}else{window.location.href='${createLink(uri: '/dashboard')}';}" class="notif-bell-btn" title="View Notifications" style="position: relative; width: 36px; height: 36px; border-radius: 50%; background: #0c1e38; border: 1px solid #16325c; display: inline-flex; align-items: center; justify-content: center; color: #cbd5e1; font-size: 15px; margin-right: 8px; text-decoration: none;">
                    <i class="bi bi-bell"></i>
                </a>

                <!-- Global Topbar User Profile Dropdown -->
                <div class="global-user-dropdown-wrap">
                    <button type="button" class="global-user-btn" onclick="toggleGlobalUserDropdown(event)" style="background: #0c1e38; border: 1px solid #16325c; color: #ffffff; padding: 6px 14px; border-radius: 999px; display: inline-flex; align-items: center; gap: 8px; cursor: pointer; font-size: 13px; font-weight: 600;">
                        <span style="width: 26px; height: 26px; border-radius: 50%; background: linear-gradient(135deg, #1d4ed8, #2563eb); color: #fff; display: inline-flex; align-items: center; justify-content: center; font-size: 12px; font-weight: 700;">
                            ${session.loggedInUser.fullName ? session.loggedInUser.fullName.substring(0, 1).toUpperCase() : 'U'}
                        </span>
                        <span>${session.loggedInUser.fullName ?: session.loggedInUser.username}</span>
                        <i class="bi bi-chevron-down" style="font-size: 11px; color: #94a3b8; margin-left: 2px;"></i>
                    </button>

                    <!-- Proper Vertical One-by-One Dropdown Menu -->
                    <div class="global-dropdown-menu" id="globalUserMenu">
                        <div style="padding: 12px 18px; border-bottom: 1px solid #16325c; background: rgba(255,255,255,0.02);">
                            <div style="font-weight: 700; color: #ffffff; font-size: 14px; line-height: 1.2;">${session.loggedInUser.fullName ?: session.loggedInUser.username}</div>
                            <div style="font-size: 11.5px; color: #94a3b8; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; margin-top: 3px;">${session.loggedInUser.email}</div>
                        </div>
                        <a href="${createLink(controller: 'user', action: 'profile')}" class="global-dd-item">
                            <i class="bi bi-person"></i> <span>Profile</span>
                        </a>
                        <a href="${createLink(controller: 'user', action: 'bankDetails')}" class="global-dd-item">
                            <i class="bi bi-bank"></i> <span>Bank A/C Details</span>
                        </a>
                        <g:if test="${session.isAdmin || session.isLender || session.userType == 'LENDER' || (session.userType != 'BORROWER' && session.loggedInUser?.userType != 'BORROWER')}">
                            <a href="${createLink(controller: 'user', action: 'preferences')}" class="global-dd-item">
                                <i class="bi bi-sliders2"></i> <span>Lender Preferences</span>
                            </a>
                        </g:if>
                        <a href="${createLink(controller: 'user', action: 'settings')}" class="global-dd-item">
                            <i class="bi bi-gear"></i> <span>Settings</span>
                        </a>
                        <div style="height: 1px; background: #16325c; margin: 4px 0;"></div>
                        <a href="${createLink(uri: '/logout')}" class="global-dd-item" style="color: #f87171;">
                            <i class="bi bi-box-arrow-right" style="color: #f87171;"></i> <span>Logout</span>
                        </a>
                    </div>
                </div>
            </g:else>
        </div>
    </div>
</header>

<main class="site-main ${session.loggedInUser ? 'app-logged-in-main' : ''}">
    <g:if test="${!session.loggedInUser}">
        <g:if test="${flash.message || flash.error}">
            <div class="flash-container" id="globalFlashAlerts">
                <g:if test="${flash.message}">
                    <div class="flash-alert flash-success">
                        <div style="display: flex; align-items: center; gap: 10px;">
                            <i class="bi bi-check-circle-fill" style="color: #34d399; font-size: 16px;"></i>
                            <div><g:encodeAs codec="HTML">${flash.message}</g:encodeAs></div>
                        </div>
                        <button type="button" class="flash-close-btn" onclick="closeFlashAlert(this)" aria-label="Close">&times;</button>
                    </div>
                </g:if>
                <g:if test="${flash.error}">
                    <div class="flash-alert flash-danger">
                        <div style="display: flex; align-items: center; gap: 10px;">
                            <i class="bi bi-exclamation-triangle-fill" style="color: #f87171; font-size: 16px;"></i>
                            <div><g:encodeAs codec="HTML">${flash.error}</g:encodeAs></div>
                        </div>
                        <button type="button" class="flash-close-btn" onclick="closeFlashAlert(this)" aria-label="Close">&times;</button>
                    </div>
                </g:if>
            </div>
        </g:if>
        <g:layoutBody/>
    </g:if>
    <g:else>
        <div class="app-universal-container">
            <!-- Universal Left Sidebar Navigation (Logo removed because it's in top header!) -->
            <aside class="app-universal-sidebar" id="appUniversalSidebar">
                <div class="sidebar-top-section">
                    <!-- Sidebar Toggle Row (Moves to right corner when expanded, centered above Home when collapsed) -->
                    <div class="sidebar-toggle-header">
                        <button type="button" class="btn-sidebar-toggle" onclick="toggleUniversalSidebar()" title="Toggle Navigation Sidebar">
                            <i class="bi bi-list"></i>
                        </button>
                    </div>

                    <ul class="dash-nav-list">
                        <li class="dash-nav-item">
                            <a href="${createLink(uri: '/')}" class="${request.forwardURI == '/' ? 'active' : ''}">
                                <i class="bi bi-house-door"></i>
                                <span class="sidebar-text">Home</span>
                            </a>
                        </li>
                        <li class="dash-nav-item">
                            <a href="${createLink(uri: '/dashboard')}" class="${request.forwardURI == '/dashboard' || request.forwardURI == '/home/dashboard' ? 'active' : ''}">
                                <i class="bi bi-speedometer2"></i>
                                <span class="sidebar-text">Dashboard</span>
                            </a>
                        </li>
                        <g:if test="${!session.isBorrower && session.userType != 'BORROWER' && session.loggedInUser?.userType != 'BORROWER'}">
                            <li class="dash-nav-item">
                                <a href="${createLink(controller: 'grievance', action: 'searchDefaulter')}" class="${request.forwardURI.startsWith('/grievance/searchDefaulter') && params.mode != 'matching' ? 'active' : ''}">
                                    <i class="bi bi-search"></i>
                                    <span class="sidebar-text">Find Borrowers</span>
                                </a>
                            </li>
                        </g:if>
                        <g:if test="${session.isAdmin || (!session.isLender && session.userType != 'LENDER' && (session.isBorrower || session.userType == 'BORROWER' || session.loggedInUser?.userType == 'BORROWER'))}">
                            <li class="dash-nav-item">
                                <a href="${createLink(controller: 'grievance', action: 'searchLender')}" class="${request.forwardURI.startsWith('/grievance/searchLender') ? 'active' : ''}">
                                    <i class="bi bi-building"></i>
                                    <span class="sidebar-text">Find Lenders</span>
                                </a>
                            </li>
                        </g:if>
                        <g:if test="${!session.isBorrower && session.userType != 'BORROWER' && session.loggedInUser?.userType != 'BORROWER'}">
                            <li class="dash-nav-item">
                                <a href="${createLink(controller: 'grievance', action: 'create')}" class="${request.forwardURI.startsWith('/grievance/create') || request.forwardURI.startsWith('/grievance/register') ? 'active' : ''}">
                                    <i class="bi bi-file-earmark-plus"></i>
                                    <span class="sidebar-text">Grievance Register</span>
                                </a>
                            </li>
                            <li class="dash-nav-item">
                                <a href="${createLink(controller: 'grievance', action: 'list')}" class="${(request.forwardURI == '/grievance/list' || request.forwardURI == '/grievance') && !params.filter ? 'active' : ''}">
                                    <i class="bi bi-card-list"></i>
                                    <span class="sidebar-text">My Activities</span>
                                </a>
                            </li>
                        </g:if>
                        <li class="dash-nav-item">
                            <a href="${createLink(controller: 'grievance', action: 'myComplaints')}" class="${request.forwardURI.startsWith('/grievance/myComplaints') || request.forwardURI == '/my-complaints' ? 'active' : ''}">
                                <i class="bi bi-shield-exclamation"></i>
                                <span class="sidebar-text">My Complaints</span>
                            </a>
                        </li>
                        <li class="dash-nav-item">
                            <a href="${createLink(controller: 'user', action: 'requirements')}" class="${request.forwardURI.startsWith('/user/requirements') || request.forwardURI == '/my-requirements' ? 'active' : ''}">
                                <i class="bi bi-briefcase"></i>
                                <span class="sidebar-text">My Requirements</span>
                            </a>
                        </li>
                        <g:if test="${!session.isBorrower && session.userType != 'BORROWER' && session.loggedInUser?.userType != 'BORROWER'}">
                            <li class="dash-nav-item">
                                <a href="${createLink(controller: 'grievance', action: 'searchDefaulter', params: [mode: 'matching'])}" class="${params.mode == 'matching' ? 'active' : ''}">
                                    <i class="bi bi-people"></i>
                                    <span class="sidebar-text">Grievance Matching</span>
                                </a>
                            </li>
                        </g:if>
                        <li class="dash-nav-item">
                            <a href="${createLink(controller: 'payment', action: 'index')}" class="${request.forwardURI.startsWith('/payment') ? 'active' : ''}">
                                <i class="bi bi-credit-card"></i>
                                <span class="sidebar-text">Payment Details</span>
                            </a>
                        </li>
                        <g:if test="${session.isAdmin || session.loggedInUser?.username == 'admin' || session.permissions?.AUDIT_LOGS?.view}">
                            <li class="dash-nav-item">
                                <a href="${createLink(uri: '/audit')}" class="${request.forwardURI.startsWith('/audit') ? 'active' : ''}">
                                    <i class="bi bi-shield-lock"></i>
                                    <span class="sidebar-text">Audit Trail</span>
                                </a>
                            </li>
                        </g:if>
                        <g:if test="${session.isAdmin || session.loggedInUser?.username == 'admin' || session.permissions?.USER_PERMISSIONS?.view}">
                            <li class="dash-nav-item">
                                <a href="${createLink(controller: 'permission', action: 'index')}" class="${request.forwardURI.startsWith('/permission') ? 'active' : ''}">
                                    <i class="bi bi-sliders"></i>
                                    <span class="sidebar-text">User Management</span>
                                </a>
                            </li>
                        </g:if>
                    </ul>
                </div>

                <!-- Safe â€¢ Secure â€¢ Trusted Trust Badge -->
                <div class="sidebar-badge-box">
                    <i class="bi bi-shield-check"></i>
                    <h5>Safe â€¢ Secure â€¢ Trusted</h5>
                    <p>Your Partner in Responsible Lending</p>
                </div>
            </aside>

            <!-- Main Content Area (Unified Canvas) -->
            <div class="app-main-canvas">
                <g:if test="${flash.message || flash.error}">
                    <div class="flash-container" id="globalFlashAlerts" style="margin-top: 16px;">
                        <g:if test="${flash.message}">
                            <div class="flash-alert flash-success">
                                <div style="display: flex; align-items: center; gap: 10px;">
                                    <i class="bi bi-check-circle-fill" style="color: #34d399; font-size: 16px;"></i>
                                    <div><g:encodeAs codec="HTML">${flash.message}</g:encodeAs></div>
                                </div>
                                <button type="button" class="flash-close-btn" onclick="closeFlashAlert(this)" aria-label="Close">&times;</button>
                            </div>
                        </g:if>
                        <g:if test="${flash.error}">
                            <div class="flash-alert flash-danger">
                                <div style="display: flex; align-items: center; gap: 10px;">
                                    <i class="bi bi-exclamation-triangle-fill" style="color: #f87171; font-size: 16px;"></i>
                                    <div><g:encodeAs codec="HTML">${flash.error}</g:encodeAs></div>
                                </div>
                                <button type="button" class="flash-close-btn" onclick="closeFlashAlert(this)" aria-label="Close">&times;</button>
                            </div>
                        </g:if>
                    </div>
                </g:if>
                <g:layoutBody/>
            </div>
        </div>
    </g:else>
</main>

<footer class="site-footer">
    <div class="footer-inner">
        <div>Â© ${new java.text.SimpleDateFormat('yyyy').format(new Date())} Sathya Technologies. All rights reserved.</div>
        <div class="footer-links">
            <a href="${createLink(uri: '/')}">Home</a>
            <a href="${createLink(uri: '/about')}">About</a>
            <a href="${createLink(uri: '/contact')}">Contact</a>
        </div>
    </div>
</footer>

<asset:javascript src="application.js"/>
<script>
// Auto-dismiss Flash Alerts after 4 seconds
document.addEventListener('DOMContentLoaded', function() {
    var alerts = document.querySelectorAll('.flash-alert');
    if (alerts.length > 0) {
        setTimeout(function() {
            alerts.forEach(function(alert) {
                alert.style.transition = 'opacity 0.4s ease, transform 0.4s ease';
                alert.style.opacity = '0';
                alert.style.transform = 'translateY(-12px)';
                setTimeout(function() { alert.remove(); }, 400);
            });
        }, 4000);
    }
});

function closeFlashAlert(btn) {
    var alert = btn.closest('.flash-alert');
    if (alert) {
        alert.style.transition = 'opacity 0.25s ease, transform 0.25s ease';
        alert.style.opacity = '0';
        alert.style.transform = 'translateY(-12px)';
        setTimeout(function() { alert.remove(); }, 250);
    }
}

function toggleGlobalUserDropdown(event) {
    event.stopPropagation();
    var menu = document.getElementById('globalUserMenu');
    if (menu) {
        menu.classList.toggle('show');
    }
}

function toggleUniversalSidebar() {
    var sb = document.getElementById('appUniversalSidebar');
    if (sb) {
        sb.classList.toggle('collapsed');
    }
}

document.addEventListener('click', function(e) {
    var menu = document.getElementById('globalUserMenu');
    if (menu && menu.classList.contains('show')) {
        if (!e.target.closest('.global-user-dropdown-wrap')) {
            menu.classList.remove('show');
        }
    }
});

// Universal Internationalization Engine
var GMS_I18N = {
    ta: {
        "E-Sevai Portal": "à®ªà®£à®®à¯ à®•à®Ÿà®©à¯ à®µà®´à®™à¯à®•à¯à®ªà®µà®°à¯",
        "Management System": "à®®à¯‡à®²à®¾à®£à¯à®®à¯ˆ à®…à®®à¯ˆà®ªà¯à®ªà¯",
        "FAIR â€¢ TRANSPARENT â€¢ ACCOUNTABLE": "à®¨à¯‡à®°à¯à®®à¯ˆà®¯à®¾à®©à®¤à¯ â€¢ à®µà¯†à®³à®¿à®ªà¯à®ªà®Ÿà¯ˆà®¯à®¾à®©à®¤à¯ â€¢ à®ªà¯Šà®±à¯à®ªà¯à®ªà®¾à®©à®¤à¯",
        "Home": "à®®à¯à®•à®ªà¯à®ªà¯",
        "Dashboard": "à®Ÿà®¾à®·à¯à®ªà¯‹à®°à¯à®Ÿà¯",
        "Borrower Search": "à®•à®Ÿà®©à¯ à®µà®¾à®™à¯à®•à¯à®ªà®µà®°à¯ à®¤à¯‡à®Ÿà®²à¯",
        "Find Borrowers": "à®•à®Ÿà®©à¯ à®µà®¾à®™à¯à®•à¯à®ªà®µà®°à¯ à®¤à¯‡à®Ÿà®²à¯",
        "Lender Search": "à®•à®Ÿà®©à¯ à®µà®´à®™à¯à®•à¯à®ªà®µà®°à¯ à®¤à¯‡à®Ÿà®²à¯",
        "Find Lenders": "à®•à®Ÿà®©à¯ à®µà®´à®™à¯à®•à¯à®ªà®µà®°à¯ à®¤à¯‡à®Ÿà®²à¯",
        "Grievance Register": "à®•à¯à®±à¯ˆ à®ªà®¤à®¿à®µà¯",
        "My Activities": "à®Žà®©à®¤à¯ à®šà¯†à®¯à®²à¯à®ªà®¾à®Ÿà¯à®•à®³à¯",
        "My Complaints": "à®Žà®©à®¤à¯ à®ªà¯à®•à®¾à®°à¯à®•à®³à¯",
        "My Requirements": "à®Žà®©à®¤à¯ à®¤à¯‡à®µà¯ˆà®•à®³à¯",
        "Grievance Matching": "à®•à¯à®±à¯ˆ à®ªà¯Šà®°à¯à®¤à¯à®¤à®®à¯",
        "Payment Details": "à®•à®Ÿà¯à®Ÿà®£ à®µà®¿à®µà®°à®™à¯à®•à®³à¯",
        "Audit Trail": "à®¤à®£à®¿à®•à¯à®•à¯ˆ à®ªà®¤à®¿à®µà¯",
        "User Permissions": "à®ªà®¯à®©à®°à¯ à®…à®©à¯à®®à®¤à®¿à®•à®³à¯",
        "User Management": "à®ªà®¯à®©à®°à¯ à®®à¯‡à®²à®¾à®£à¯à®®à¯ˆ",
        "Safe â€¢ Secure â€¢ Trusted": "à®ªà®¾à®¤à¯à®•à®¾à®ªà¯à®ªà®¾à®©à®¤à¯ â€¢ à®¨à®®à¯à®ªà®•à®®à®¾à®©à®¤à¯",
        "Your Partner in Responsible Lending": "à®ªà¯Šà®±à¯à®ªà¯à®ªà®¾à®© à®•à®Ÿà®©à¯à®•à¯à®•à®¾à®© à®‰à®™à¯à®•à®³à¯ à®ªà®™à¯à®•à¯à®¤à®¾à®°à®°à¯",
        "Profile": "à®šà¯à®¯à®µà®¿à®µà®°à®®à¯",
        "Settings": "à®…à®®à¯ˆà®ªà¯à®ªà¯à®•à®³à¯",
        "Account Settings": "à®•à®£à®•à¯à®•à¯ à®…à®®à¯ˆà®ªà¯à®ªà¯à®•à®³à¯",
        "Bank Account Details": "à®µà®™à¯à®•à®¿ à®•à®£à®•à¯à®•à¯ à®µà®¿à®µà®°à®™à¯à®•à®³à¯",
        "Bank Details": "à®µà®™à¯à®•à®¿ à®µà®¿à®µà®°à®™à¯à®•à®³à¯",
        "Logout": "à®µà¯†à®³à®¿à®¯à¯‡à®±à¯",
        "Preferences": "à®µà®¿à®°à¯à®ªà¯à®ªà®™à¯à®•à®³à¯",
        "Lender Preferences": "à®•à®Ÿà®©à¯ à®µà®´à®™à¯à®•à¯à®ªà®µà®°à¯ à®µà®¿à®°à¯à®ªà¯à®ªà®™à¯à®•à®³à¯",
        "Back to Dashboard": "à®Ÿà®¾à®·à¯à®ªà¯‹à®°à¯à®Ÿà¯à®•à¯à®•à¯ à®¤à®¿à®°à¯à®®à¯à®ªà¯",
        "My Account": "à®Žà®©à®¤à¯ à®•à®£à®•à¯à®•à¯",
        "View and update your personal information.": "à®‰à®™à¯à®•à®³à¯ à®¤à®©à®¿à®ªà¯à®ªà®Ÿà¯à®Ÿ à®¤à®•à®µà®²à¯à®•à®³à¯ˆà®ªà¯ à®ªà®¾à®°à¯à®¤à¯à®¤à¯ à®ªà¯à®¤à¯à®ªà¯à®ªà®¿à®•à¯à®•à®µà¯à®®à¯.",
        "Personal Information": "à®¤à®©à®¿à®ªà¯à®ªà®Ÿà¯à®Ÿ à®¤à®•à®µà®²à¯",
        "Full Name": "à®®à¯à®´à¯à®ªà¯ à®ªà¯†à®¯à®°à¯",
        "Gender": "à®ªà®¾à®²à®¿à®©à®®à¯",
        "Select Gender": "à®ªà®¾à®²à®¿à®©à®¤à¯à®¤à¯ˆà®¤à¯ à®¤à¯‡à®°à¯à®¨à¯à®¤à¯†à®Ÿà¯à®•à¯à®•à®µà¯à®®à¯",
        "Male": "à®†à®£à¯",
        "Female": "à®ªà¯†à®£à¯",
        "Other": "à®®à®±à¯à®±à®µà¯ˆ",
        "Email ID": "à®®à®¿à®©à¯à®©à®žà¯à®šà®²à¯ à®®à¯à®•à®µà®°à®¿",
        "Marital Status": "à®¤à®¿à®°à¯à®®à®£ à®¨à®¿à®²à¯ˆ",
        "Select Status": "à®¨à®¿à®²à¯ˆà®¯à¯ˆà®¤à¯ à®¤à¯‡à®°à¯à®¨à¯à®¤à¯†à®Ÿà¯à®•à¯à®•à®µà¯à®®à¯",
        "Single": "à®¤à®¿à®°à¯à®®à®£à®®à®¾à®•à®¾à®¤à®µà®°à¯",
        "Married": "à®¤à®¿à®°à¯à®®à®£à®®à®¾à®©à®µà®°à¯",
        "Divorced": "à®µà®¿à®µà®¾à®•à®°à®¤à¯à®¤à¯ à®ªà¯†à®±à¯à®±à®µà®°à¯",
        "Widowed": "à®µà®¿à®¤à®µà¯ˆ / à®µà®¿à®¤à®µà¯ˆ",
        "Mobile Number": "à®•à¯ˆà®ªà¯‡à®šà®¿ à®Žà®£à¯",
        "Occupation": "à®¤à¯Šà®´à®¿à®²à¯",
        "Date of Birth": "à®ªà®¿à®±à®¨à¯à®¤ à®¤à¯‡à®¤à®¿",
        "Annual Income (â‚¹)": "à®†à®£à¯à®Ÿà¯ à®µà®°à¯à®®à®¾à®©à®®à¯ (â‚¹)",
        "Address Details": "à®®à¯à®•à®µà®°à®¿ à®µà®¿à®µà®°à®™à¯à®•à®³à¯",
        "Address Line 1": "à®®à¯à®•à®µà®°à®¿ à®µà®°à®¿ 1",
        "Address Line 2": "à®®à¯à®•à®µà®°à®¿ à®µà®°à®¿ 2",
        "City / Town": "à®¨à®•à®°à®®à¯ / à®Šà®°à¯",
        "District": "à®®à®¾à®µà®Ÿà¯à®Ÿà®®à¯",
        "State": "à®®à®¾à®¨à®¿à®²à®®à¯",
        "Select State": "à®®à®¾à®¨à®¿à®²à®¤à¯à®¤à¯ˆà®¤à¯ à®¤à¯‡à®°à¯à®¨à¯à®¤à¯†à®Ÿà¯à®•à¯à®•à®µà¯à®®à¯",
        "PIN Code": "à®…à®žà¯à®šà®²à¯ à®•à¯à®±à®¿à®¯à¯€à®Ÿà¯",
        "Role & Account Details": "à®ªà®™à¯à®•à¯ & à®•à®£à®•à¯à®•à¯ à®µà®¿à®µà®°à®™à¯à®•à®³à¯",
        "Role": "à®ªà®™à¯à®•à¯",
        "Department": "à®¤à¯à®±à¯ˆ",
        "User ID": "à®ªà®¯à®©à®°à¯ à®à®Ÿà®¿",
        "Account Status": "à®•à®£à®•à¯à®•à¯ à®¨à®¿à®²à¯ˆ",
        "Language": "à®®à¯Šà®´à®¿",
        "Timezone": "à®¨à¯‡à®° à®®à®£à¯à®Ÿà®²à®®à¯",
        "Save Changes": "à®®à®¾à®±à¯à®±à®™à¯à®•à®³à¯ˆà®šà¯ à®šà¯‡à®®à®¿",
        "Note: Fields marked with * are mandatory.": "à®•à¯à®±à®¿à®ªà¯à®ªà¯: * à®•à¯à®±à®¿à®¯à®¿à®Ÿà®ªà¯à®ªà®Ÿà¯à®Ÿ à®ªà¯à®²à®™à¯à®•à®³à¯ à®•à®Ÿà¯à®Ÿà®¾à®¯à®®à®¾à®•à¯à®®à¯.",
        "Joined:": "à®‡à®£à¯ˆà®¨à¯à®¤à®¤à¯:",
        "No phone linked": "à®¤à¯Šà®²à¯ˆà®ªà¯‡à®šà®¿ à®‡à®£à¯ˆà®•à¯à®•à®ªà¯à®ªà®Ÿà®µà®¿à®²à¯à®²à¯ˆ",
        "No email on record": "à®®à®¿à®©à¯à®©à®žà¯à®šà®²à¯ à®ªà®¤à®¿à®µà¯ à®šà¯†à®¯à¯à®¯à®ªà¯à®ªà®Ÿà®µà®¿à®²à¯à®²à¯ˆ",
        "Administrator": "à®¨à®¿à®°à¯à®µà®¾à®•à®¿",
        "E-Sevai Portal": "à®•à®Ÿà®©à¯ à®µà®´à®™à¯à®•à¯à®ªà®µà®°à¯",
        "Admin": "à®¨à®¿à®°à¯à®µà®¾à®•à®¿",
        "ACTIVE": "à®šà¯†à®¯à®²à®¿à®²à¯ à®‰à®³à¯à®³à®¤à¯",
        "Active": "à®šà¯†à®¯à®²à®¿à®²à¯ à®‰à®³à¯à®³à®¤à¯",
        "Security & Access": "à®ªà®¾à®¤à¯à®•à®¾à®ªà¯à®ªà¯ & à®…à®£à¯à®•à®²à¯",
        "Preferences & Display": "à®µà®¿à®°à¯à®ªà¯à®ªà®™à¯à®•à®³à¯ & à®•à®¾à®Ÿà¯à®šà®¿",
        "Change Password": "à®•à®Ÿà®µà¯à®šà¯à®šà¯Šà®²à¯à®²à¯ˆ à®®à®¾à®±à¯à®±à®µà¯à®®à¯",
        "Update your account password to keep it secure.": "à®ªà®¾à®¤à¯à®•à®¾à®ªà¯à®ªà®¾à®• à®µà¯ˆà®¤à¯à®¤à®¿à®°à¯à®•à¯à®• à®‰à®™à¯à®•à®³à¯ à®•à®£à®•à¯à®•à®¿à®©à¯ à®•à®Ÿà®µà¯à®šà¯à®šà¯Šà®²à¯à®²à¯ˆà®ªà¯ à®ªà¯à®¤à¯à®ªà¯à®ªà®¿à®•à¯à®•à®µà¯à®®à¯.",
        "Current Password": "à®¤à®±à¯à®ªà¯‹à®¤à¯ˆà®¯ à®•à®Ÿà®µà¯à®šà¯à®šà¯Šà®²à¯",
        "New Password": "à®ªà¯à®¤à®¿à®¯ à®•à®Ÿà®µà¯à®šà¯à®šà¯Šà®²à¯",
        "Confirm Password": "à®•à®Ÿà®µà¯à®šà¯à®šà¯Šà®²à¯à®²à¯ˆ à®‰à®±à¯à®¤à®¿à®ªà¯à®ªà®Ÿà¯à®¤à¯à®¤à®µà¯à®®à¯",
        "Update Password": "à®•à®Ÿà®µà¯à®šà¯à®šà¯Šà®²à¯à®²à¯ˆà®ªà¯ à®ªà¯à®¤à¯à®ªà¯à®ªà®¿à®•à¯à®•à®µà¯à®®à¯",
        "Password Policy:": "à®•à®Ÿà®µà¯à®šà¯à®šà¯Šà®²à¯ à®•à¯Šà®³à¯à®•à¯ˆ:",
        "Two-Factor Authentication (2FA)": "à®‡à®°à®£à¯à®Ÿà¯ à®•à®¾à®°à®£à®¿ à®…à®™à¯à®•à¯€à®•à®¾à®°à®®à¯ (2FA)",
        "Add an extra layer of security to your account.": "à®‰à®™à¯à®•à®³à¯ à®•à®£à®•à¯à®•à®¿à®±à¯à®•à¯ à®•à¯‚à®Ÿà¯à®¤à®²à¯ à®ªà®¾à®¤à¯à®•à®¾à®ªà¯à®ªà¯ˆà®šà¯ à®šà¯‡à®°à¯à®•à¯à®•à®µà¯à®®à¯.",
        "Enable Two-Factor Authentication": "à®‡à®°à®£à¯à®Ÿà¯ à®•à®¾à®°à®£à®¿ à®…à®™à¯à®•à¯€à®•à®¾à®°à®¤à¯à®¤à¯ˆ à®‡à®¯à®•à¯à®•à®µà¯à®®à¯",
        "Enable 2FA": "2FA à®‡à®¯à®•à¯à®•à®µà¯à®®à¯",
        "OTP Delivery Method": "OTP à®…à®©à¯à®ªà¯à®ªà¯à®®à¯ à®®à¯à®±à¯ˆ",
        "Active Sessions": "à®šà¯†à®¯à®²à®¿à®²à¯ à®‰à®³à¯à®³ à®…à®®à®°à¯à®µà¯à®•à®³à¯",
        "Manage devices where your account is currently logged in.": "à®‰à®™à¯à®•à®³à¯ à®•à®£à®•à¯à®•à¯ à®¤à®±à¯à®ªà¯‹à®¤à¯ à®‰à®³à¯à®¨à¯à®´à¯ˆà®¨à¯à®¤à¯à®³à¯à®³ à®šà®¾à®¤à®©à®™à¯à®•à®³à¯ˆ à®¨à®¿à®°à¯à®µà®•à®¿à®•à¯à®•à®µà¯à®®à¯.",
        "Device / Browser": "à®šà®¾à®¤à®©à®®à¯ / à®‰à®²à®¾à®µà®¿",
        "Location (IP)": "à®‡à®°à¯à®ªà¯à®ªà®¿à®Ÿà®®à¯ (IP)",
        "Last Active": "à®•à®Ÿà¯ˆà®šà®¿à®¯à®¾à®• à®šà¯†à®¯à®²à®¿à®²à¯ à®‡à®°à¯à®¨à¯à®¤à®¤à¯",
        "Sign Out": "à®µà¯†à®³à®¿à®¯à¯‡à®±à¯",
        "This Device": "à®‡à®¨à¯à®¤ à®šà®¾à®¤à®©à®®à¯",
        "Login Alerts": "à®‰à®³à¯à®¨à¯à®´à¯ˆà®µà¯ à®µà®¿à®´à®¿à®ªà¯à®ªà¯‚à®Ÿà¯à®Ÿà®²à¯à®•à®³à¯",
        "Get notified about important account activities.": "à®®à¯à®•à¯à®•à®¿à®¯à®®à®¾à®© à®•à®£à®•à¯à®•à¯ à®¨à®Ÿà®µà®Ÿà®¿à®•à¯à®•à¯ˆà®•à®³à¯ à®ªà®±à¯à®±à®¿ à®…à®±à®¿à®µà®¿à®•à¯à®•à®ªà¯à®ªà®Ÿà¯à®®à¯.",
        "New Login Alert": "à®ªà¯à®¤à®¿à®¯ à®‰à®³à¯à®¨à¯à®´à¯ˆà®µà¯ à®Žà®šà¯à®šà®°à®¿à®•à¯à®•à¯ˆ",
        "Location Change Alert": "à®‡à®°à¯à®ªà¯à®ªà®¿à®Ÿ à®®à®¾à®±à¯à®± à®Žà®šà¯à®šà®°à®¿à®•à¯à®•à¯ˆ",
        "Password Change Alert": "à®•à®Ÿà®µà¯à®šà¯à®šà¯Šà®²à¯ à®®à®¾à®±à¯à®± à®Žà®šà¯à®šà®°à®¿à®•à¯à®•à¯ˆ",
        "Account Deactivation": "à®•à®£à®•à¯à®•à¯ à®šà¯†à®¯à®²à®¿à®´à®ªà¯à®ªà¯",
        "Deactivate Account": "à®•à®£à®•à¯à®•à¯ˆ à®šà¯†à®¯à®²à®¿à®´à®•à¯à®•à®šà¯ à®šà¯†à®¯à¯",
        "Email Notifications": "à®®à®¿à®©à¯à®©à®žà¯à®šà®²à¯ à®…à®±à®¿à®µà®¿à®ªà¯à®ªà¯à®•à®³à¯",
        "SMS Notifications": "à®Žà®¸à¯à®Žà®®à¯à®Žà®¸à¯ à®…à®±à®¿à®µà®¿à®ªà¯à®ªà¯à®•à®³à¯",
        "Dashboard Layout": "à®Ÿà®¾à®·à¯à®ªà¯‹à®°à¯à®Ÿà¯ à®¤à®³à®µà®®à¯ˆà®ªà¯à®ªà¯",
        "Card View": "à®…à®Ÿà¯à®Ÿà¯ˆ à®•à®¾à®Ÿà¯à®šà®¿",
        "List View": "à®ªà®Ÿà¯à®Ÿà®¿à®¯à®²à¯ à®•à®¾à®Ÿà¯à®šà®¿",
        "Compact View": "à®šà¯à®°à¯à®•à¯à®•à®®à®¾à®© à®•à®¾à®Ÿà¯à®šà®¿",
        "Theme Selection": "à®¤à¯€à®®à¯ à®¤à¯‡à®°à¯à®µà¯",
        "Light Theme": "à®µà¯†à®³à®¿à®šà¯à®š à®¤à¯€à®®à¯",
        "Dark Theme": "à®‡à®°à¯à®£à¯à®Ÿ à®¤à¯€à®®à¯",
        "Save Preferences": "à®µà®¿à®°à¯à®ªà¯à®ªà®™à¯à®•à®³à¯ˆà®šà¯ à®šà¯‡à®®à®¿",
        "Reset": "à®®à¯€à®Ÿà¯à®Ÿà®®à¯ˆ",
        "Bank Account Information": "à®µà®™à¯à®•à®¿ à®•à®£à®•à¯à®•à¯ à®¤à®•à®µà®²à¯",
        "Account Holder Name": "à®•à®£à®•à¯à®•à¯ à®µà¯ˆà®¤à¯à®¤à®¿à®°à¯à®ªà¯à®ªà®µà®°à¯ à®ªà¯†à®¯à®°à¯",
        "Bank Name": "à®µà®™à¯à®•à®¿ à®ªà¯†à®¯à®°à¯",
        "Branch Name": "à®•à®¿à®³à¯ˆ à®ªà¯†à®¯à®°à¯",
        "Account Number": "à®•à®£à®•à¯à®•à¯ à®Žà®£à¯",
        "IFSC Code": "IFSC à®•à¯à®±à®¿à®¯à¯€à®Ÿà¯",
        "Account Type": "à®•à®£à®•à¯à®•à¯ à®µà®•à¯ˆ",
        "Savings Account": "à®šà¯‡à®®à®¿à®ªà¯à®ªà¯ à®•à®£à®•à¯à®•à¯",
        "Current Account": "à®¨à®Ÿà®ªà¯à®ªà¯ à®•à®£à®•à¯à®•à¯",
        "Verification Status": "à®šà®°à®¿à®ªà®¾à®°à¯à®ªà¯à®ªà¯ à®¨à®¿à®²à¯ˆ",
        "Verified": "à®šà®°à®¿à®ªà®¾à®°à¯à®•à¯à®•à®ªà¯à®ªà®Ÿà¯à®Ÿà®¤à¯",
        "Bank Account Verified": "à®µà®™à¯à®•à®¿ à®•à®£à®•à¯à®•à¯ à®šà®°à®¿à®ªà®¾à®°à¯à®•à¯à®•à®ªà¯à®ªà®Ÿà¯à®Ÿà®¤à¯",
        "Profile information successfully updated!": "à®šà¯à®¯à®µà®¿à®µà®° à®¤à®•à®µà®²à¯ à®µà¯†à®±à¯à®±à®¿à®•à®°à®®à®¾à®• à®ªà¯à®¤à¯à®ªà¯à®ªà®¿à®•à¯à®•à®ªà¯à®ªà®Ÿà¯à®Ÿà®¤à¯!",
        "Bank account details successfully saved.": "à®µà®™à¯à®•à®¿ à®•à®£à®•à¯à®•à¯ à®µà®¿à®µà®°à®™à¯à®•à®³à¯ à®µà¯†à®±à¯à®±à®¿à®•à®°à®®à®¾à®• à®šà¯‡à®®à®¿à®•à¯à®•à®ªà¯à®ªà®Ÿà¯à®Ÿà®©.",
        "Preferences successfully updated and applied across application.": "à®µà®¿à®°à¯à®ªà¯à®ªà®™à¯à®•à®³à¯ à®µà¯†à®±à¯à®±à®¿à®•à®°à®®à®¾à®• à®ªà¯à®¤à¯à®ªà¯à®ªà®¿à®•à¯à®•à®ªà¯à®ªà®Ÿà¯à®Ÿà¯ à®ªà®¯à®©à¯à®ªà®¾à®Ÿà¯ à®®à¯à®´à¯à®µà®¤à¯à®®à¯ à®ªà®¯à®©à¯à®ªà®Ÿà¯à®¤à¯à®¤à®ªà¯à®ªà®Ÿà¯à®Ÿà®©."
    },
    hi: {
        "E-Sevai Portal": "à¤¸à¤¾à¤¹à¥‚à¤•à¤¾à¤°",
        "Management System": "à¤ªà¥à¤°à¤¬à¤‚à¤§à¤¨ à¤ªà¥à¤°à¤£à¤¾à¤²à¥€",
        "FAIR â€¢ TRANSPARENT â€¢ ACCOUNTABLE": "à¤¨à¤¿à¤·à¥à¤ªà¤•à¥à¤· â€¢ à¤ªà¤¾à¤°à¤¦à¤°à¥à¤¶à¥€ â€¢ à¤œà¤µà¤¾à¤¬à¤¦à¥‡à¤¹",
        "Home": "à¤¹à¥‹à¤®",
        "Dashboard": "à¤¡à¥ˆà¤¶à¤¬à¥‹à¤°à¥à¤¡",
        "Borrower Search": "à¤‰à¤§à¤¾à¤°à¤•à¤°à¥à¤¤à¤¾ à¤–à¥‹à¤œ",
        "Find Borrowers": "à¤‰à¤§à¤¾à¤°à¤•à¤°à¥à¤¤à¤¾ à¤–à¥‹à¤œ",
        "Lender Search": "à¤‹à¤£à¤¦à¤¾à¤¤à¤¾ à¤–à¥‹à¤œ",
        "Find Lenders": "à¤‹à¤£à¤¦à¤¾à¤¤à¤¾ à¤–à¥‹à¤œ",
        "Grievance Register": "à¤¶à¤¿à¤•à¤¾à¤¯à¤¤ à¤ªà¤‚à¤œà¥€à¤•à¤°à¤£",
        "My Activities": "à¤®à¥‡à¤°à¥€ à¤—à¤¤à¤¿à¤µà¤¿à¤§à¤¿à¤¯à¤¾à¤",
        "My Complaints": "à¤®à¥‡à¤°à¥€ à¤¶à¤¿à¤•à¤¾à¤¯à¤¤à¥‡à¤‚",
        "My Requirements": "à¤®à¥‡à¤°à¥€ à¤†à¤µà¤¶à¥à¤¯à¤•à¤¤à¤¾à¤à¤‚",
        "Grievance Matching": "à¤¶à¤¿à¤•à¤¾à¤¯à¤¤ à¤®à¤¿à¤²à¤¾à¤¨",
        "Payment Details": "à¤­à¥à¤—à¤¤à¤¾à¤¨ à¤µà¤¿à¤µà¤°à¤£",
        "Audit Trail": "à¤‘à¤¡à¤¿à¤Ÿ à¤Ÿà¥à¤°à¥‡à¤²",
        "User Permissions": "à¤‰à¤ªà¤¯à¥‹à¤—à¤•à¤°à¥à¤¤à¤¾ à¤…à¤¨à¥à¤®à¤¤à¤¿à¤¯à¤¾à¤",
        "User Management": "à¤‰à¤ªà¤¯à¥‹à¤—à¤•à¤°à¥à¤¤à¤¾ à¤ªà¥à¤°à¤¬à¤‚à¤§à¤¨",
        "Safe â€¢ Secure â€¢ Trusted": "à¤¸à¥à¤°à¤•à¥à¤·à¤¿à¤¤ â€¢ à¤µà¤¿à¤¶à¥à¤µà¤¸à¤¨à¥€à¤¯",
        "Your Partner in Responsible Lending": "à¤œà¤¿à¤®à¥à¤®à¥‡à¤¦à¤¾à¤° à¤‹à¤£ à¤®à¥‡à¤‚ à¤†à¤ªà¤•à¤¾ à¤­à¤¾à¤—à¥€à¤¦à¤¾à¤°",
        "Profile": "à¤ªà¥à¤°à¥‹à¤«à¤¼à¤¾à¤‡à¤²",
        "Settings": "à¤¸à¥‡à¤Ÿà¤¿à¤‚à¤—à¥à¤¸",
        "Account Settings": "à¤–à¤¾à¤¤à¤¾ à¤¸à¥‡à¤Ÿà¤¿à¤‚à¤—à¥à¤¸",
        "Bank Account Details": "à¤¬à¥ˆà¤‚à¤• à¤–à¤¾à¤¤à¤¾ à¤µà¤¿à¤µà¤°à¤£",
        "Bank Details": "à¤¬à¥ˆà¤‚à¤• à¤µà¤¿à¤µà¤°à¤£",
        "Logout": "à¤²à¥‰à¤— à¤†à¤‰à¤Ÿ",
        "Preferences": "à¤ªà¥à¤°à¤¾à¤¥à¤®à¤¿à¤•à¤¤à¤¾à¤à¤‚",
        "Lender Preferences": "à¤‹à¤£à¤¦à¤¾à¤¤à¤¾ à¤ªà¥à¤°à¤¾à¤¥à¤®à¤¿à¤•à¤¤à¤¾à¤à¤‚",
        "Back to Dashboard": "à¤¡à¥ˆà¤¶à¤¬à¥‹à¤°à¥à¤¡ à¤ªà¤° à¤µà¤¾à¤ªà¤¸ à¤œà¤¾à¤à¤‚",
        "My Account": "à¤®à¥‡à¤°à¤¾ à¤–à¤¾à¤¤à¤¾",
        "View and update your personal information.": "à¤…à¤ªà¤¨à¥€ à¤µà¥à¤¯à¤•à¥à¤¤à¤¿à¤—à¤¤ à¤œà¤¾à¤¨à¤•à¤¾à¤°à¥€ à¤¦à¥‡à¤–à¥‡à¤‚ à¤”à¤° à¤…à¤ªà¤¡à¥‡à¤Ÿ à¤•à¤°à¥‡à¤‚à¥¤",
        "Personal Information": "à¤µà¥à¤¯à¤•à¥à¤¤à¤¿à¤—à¤¤ à¤œà¤¾à¤¨à¤•à¤¾à¤°à¥€",
        "Full Name": "à¤ªà¥‚à¤°à¤¾ à¤¨à¤¾à¤®",
        "Gender": "à¤²à¤¿à¤‚à¤—",
        "Select Gender": "à¤²à¤¿à¤‚à¤— à¤šà¥à¤¨à¥‡à¤‚",
        "Male": "à¤ªà¥à¤°à¥à¤·",
        "Female": "à¤®à¤¹à¤¿à¤²à¤¾",
        "Other": "à¤…à¤¨à¥à¤¯",
        "Email ID": "à¤ˆà¤®à¥‡à¤² à¤†à¤ˆà¤¡à¥€",
        "Marital Status": "à¤µà¥ˆà¤µà¤¾à¤¹à¤¿à¤• à¤¸à¥à¤¥à¤¿à¤¤à¤¿",
        "Select Status": "à¤¸à¥à¤¥à¤¿à¤¤à¤¿ à¤šà¥à¤¨à¥‡à¤‚",
        "Single": "à¤…à¤µà¤¿à¤µà¤¾à¤¹à¤¿à¤¤",
        "Married": "à¤µà¤¿à¤µà¤¾à¤¹à¤¿à¤¤",
        "Divorced": "à¤¤à¤²à¤¾à¤•à¤¶à¥à¤¦à¤¾",
        "Widowed": "à¤µà¤¿à¤§à¤µà¤¾ / à¤µà¤¿à¤§à¥à¤°",
        "Mobile Number": "à¤®à¥‹à¤¬à¤¾à¤‡à¤² à¤¨à¤‚à¤¬à¤°",
        "Occupation": "à¤µà¥à¤¯à¤µà¤¸à¤¾à¤¯",
        "Date of Birth": "à¤œà¤¨à¥à¤® à¤¤à¤¿à¤¥à¤¿",
        "Annual Income (â‚¹)": "à¤µà¤¾à¤°à¥à¤·à¤¿à¤• à¤†à¤¯ (â‚¹)",
        "Address Details": "à¤ªà¤¤à¥‡ à¤•à¤¾ à¤µà¤¿à¤µà¤°à¤£",
        "Address Line 1": "à¤ªà¤¤à¤¾ à¤ªà¤‚à¤•à¥à¤¤à¤¿ 1",
        "Address Line 2": "à¤ªà¤¤à¤¾ à¤ªà¤‚à¤•à¥à¤¤à¤¿ 2",
        "City / Town": "à¤¶à¤¹à¤° / à¤•à¤¸à¥à¤¬à¤¾",
        "District": "à¤œà¤¿à¤²à¤¾",
        "State": "à¤°à¤¾à¤œà¥à¤¯",
        "Select State": "à¤°à¤¾à¤œà¥à¤¯ à¤šà¥à¤¨à¥‡à¤‚",
        "PIN Code": "à¤ªà¤¿à¤¨ à¤•à¥‹à¤¡",
        "Role & Account Details": "à¤­à¥‚à¤®à¤¿à¤•à¤¾ à¤”à¤° à¤–à¤¾à¤¤à¤¾ à¤µà¤¿à¤µà¤°à¤£",
        "Role": "à¤­à¥‚à¤®à¤¿à¤•à¤¾",
        "Department": "à¤µà¤¿à¤­à¤¾à¤—",
        "User ID": "à¤¯à¥‚à¤œà¤¼à¤° à¤†à¤ˆà¤¡à¥€",
        "Account Status": "à¤–à¤¾à¤¤à¤¾ à¤¸à¥à¤¥à¤¿à¤¤à¤¿",
        "Language": "à¤­à¤¾à¤·à¤¾",
        "Timezone": "à¤¸à¤®à¤¯ à¤•à¥à¤·à¥‡à¤¤à¥à¤°",
        "Save Changes": "à¤ªà¤°à¤¿à¤µà¤°à¥à¤¤à¤¨ à¤¸à¤¹à¥‡à¤œà¥‡à¤‚",
        "Note: Fields marked with * are mandatory.": "à¤¨à¥‹à¤Ÿ: * à¤šà¤¿à¤¹à¥à¤¨à¤¿à¤¤ à¤«à¤¼à¥€à¤²à¥à¤¡ à¤…à¤¨à¤¿à¤µà¤¾à¤°à¥à¤¯ à¤¹à¥ˆà¤‚à¥¤",
        "Joined:": "à¤¶à¤¾à¤®à¤¿à¤² à¤¹à¥à¤:",
        "No phone linked": "à¤•à¥‹à¤ˆ à¤«à¤¼à¥‹à¤¨ à¤²à¤¿à¤‚à¤• à¤¨à¤¹à¥€à¤‚",
        "No email on record": "à¤•à¥‹à¤ˆ à¤ˆà¤®à¥‡à¤² à¤°à¤¿à¤•à¥‰à¤°à¥à¤¡ à¤®à¥‡à¤‚ à¤¨à¤¹à¥€à¤‚",
        "Administrator": "à¤ªà¥à¤°à¤¶à¤¾à¤¸à¤•",
        "E-Sevai Portal": "à¤¸à¤¾à¤¹à¥‚à¤•à¤¾à¤°",
        "Admin": "à¤ªà¥à¤°à¤¶à¤¾à¤¸à¤•",
        "ACTIVE": "à¤¸à¤•à¥à¤°à¤¿à¤¯",
        "Active": "à¤¸à¤•à¥à¤°à¤¿à¤¯",
        "Security & Access": "à¤¸à¥à¤°à¤•à¥à¤·à¤¾ à¤”à¤° à¤ªà¤¹à¥à¤‚à¤š",
        "Preferences & Display": "à¤ªà¥à¤°à¤¾à¤¥à¤®à¤¿à¤•à¤¤à¤¾à¤à¤‚ à¤”à¤° à¤ªà¥à¤°à¤¦à¤°à¥à¤¶à¤¨",
        "Change Password": "à¤ªà¤¾à¤¸à¤µà¤°à¥à¤¡ à¤¬à¤¦à¤²à¥‡à¤‚",
        "Update your account password to keep it secure.": "à¤¸à¥à¤°à¤•à¥à¤·à¤¿à¤¤ à¤°à¤–à¤¨à¥‡ à¤•à¥‡ à¤²à¤¿à¤ à¤…à¤ªà¤¨à¤¾ à¤–à¤¾à¤¤à¤¾ à¤ªà¤¾à¤¸à¤µà¤°à¥à¤¡ à¤…à¤ªà¤¡à¥‡à¤Ÿ à¤•à¤°à¥‡à¤‚à¥¤",
        "Current Password": "à¤µà¤°à¥à¤¤à¤®à¤¾à¤¨ à¤ªà¤¾à¤¸à¤µà¤°à¥à¤¡",
        "New Password": "à¤¨à¤¯à¤¾ à¤ªà¤¾à¤¸à¤µà¤°à¥à¤¡",
        "Confirm Password": "à¤ªà¤¾à¤¸à¤µà¤°à¥à¤¡ à¤•à¥€ à¤ªà¥à¤·à¥à¤Ÿà¤¿ à¤•à¤°à¥‡à¤‚",
        "Update Password": "à¤ªà¤¾à¤¸à¤µà¤°à¥à¤¡ à¤…à¤ªà¤¡à¥‡à¤Ÿ à¤•à¤°à¥‡à¤‚",
        "Password Policy:": "à¤ªà¤¾à¤¸à¤µà¤°à¥à¤¡ à¤¨à¥€à¤¤à¤¿:",
        "Two-Factor Authentication (2FA)": "à¤¦à¥‹-à¤•à¤¾à¤°à¤• à¤ªà¥à¤°à¤®à¤¾à¤£à¥€à¤•à¤°à¤£ (2FA)",
        "Add an extra layer of security to your account.": "à¤…à¤ªà¤¨à¥‡ à¤–à¤¾à¤¤à¥‡ à¤®à¥‡à¤‚ à¤¸à¥à¤°à¤•à¥à¤·à¤¾ à¤•à¥€ à¤à¤• à¤…à¤¤à¤¿à¤°à¤¿à¤•à¥à¤¤ à¤ªà¤°à¤¤ à¤œà¥‹à¤¡à¤¼à¥‡à¤‚à¥¤",
        "Enable Two-Factor Authentication": "à¤¦à¥‹-à¤•à¤¾à¤°à¤• à¤ªà¥à¤°à¤®à¤¾à¤£à¥€à¤•à¤°à¤£ à¤¸à¤•à¥à¤·à¤® à¤•à¤°à¥‡à¤‚",
        "Enable 2FA": "2FA à¤¸à¤•à¥à¤·à¤® à¤•à¤°à¥‡à¤‚",
        "OTP Delivery Method": "à¤“à¤Ÿà¥€à¤ªà¥€ à¤µà¤¿à¤¤à¤°à¤£ à¤µà¤¿à¤§à¤¿",
        "Active Sessions": "à¤¸à¤•à¥à¤°à¤¿à¤¯ à¤¸à¤¤à¥à¤°",
        "Manage devices where your account is currently logged in.": "à¤‰à¤¨ à¤‰à¤ªà¤•à¤°à¤£à¥‹à¤‚ à¤•à¥‹ à¤ªà¥à¤°à¤¬à¤‚à¤§à¤¿à¤¤ à¤•à¤°à¥‡à¤‚ à¤œà¤¹à¤¾à¤ à¤†à¤ªà¤•à¤¾ à¤–à¤¾à¤¤à¤¾ à¤µà¤°à¥à¤¤à¤®à¤¾à¤¨ à¤®à¥‡à¤‚ à¤²à¥‰à¤— à¤‡à¤¨ à¤¹à¥ˆà¥¤",
        "Device / Browser": "à¤‰à¤ªà¤•à¤°à¤£ / à¤¬à¥à¤°à¤¾à¤‰à¤œà¤¼à¤°",
        "Location (IP)": "à¤¸à¥à¤¥à¤¾à¤¨ (à¤†à¤ˆà¤ªà¥€)",
        "Last Active": "à¤…à¤‚à¤¤à¤¿à¤® à¤¸à¤•à¥à¤°à¤¿à¤¯",
        "Sign Out": "à¤¸à¤¾à¤‡à¤¨ à¤†à¤‰à¤Ÿ",
        "This Device": "à¤¯à¤¹ à¤‰à¤ªà¤•à¤°à¤£",
        "Login Alerts": "à¤²à¥‰à¤—à¤¿à¤¨ à¤…à¤²à¤°à¥à¤Ÿ",
        "Get notified about important account activities.": "à¤®à¤¹à¤¤à¥à¤µà¤ªà¥‚à¤°à¥à¤£ à¤–à¤¾à¤¤à¤¾ à¤—à¤¤à¤¿à¤µà¤¿à¤§à¤¿à¤¯à¥‹à¤‚ à¤•à¥‡ à¤¬à¤¾à¤°à¥‡ à¤®à¥‡à¤‚ à¤¸à¥‚à¤šà¤¿à¤¤ à¤°à¤¹à¥‡à¤‚à¥¤",
        "New Login Alert": "à¤¨à¤¯à¤¾ à¤²à¥‰à¤—à¤¿à¤¨ à¤…à¤²à¤°à¥à¤Ÿ",
        "Location Change Alert": "à¤¸à¥à¤¥à¤¾à¤¨ à¤ªà¤°à¤¿à¤µà¤°à¥à¤¤à¤¨ à¤…à¤²à¤°à¥à¤Ÿ",
        "Password Change Alert": "à¤ªà¤¾à¤¸à¤µà¤°à¥à¤¡ à¤ªà¤°à¤¿à¤µà¤°à¥à¤¤à¤¨ à¤…à¤²à¤°à¥à¤Ÿ",
        "Account Deactivation": "à¤–à¤¾à¤¤à¤¾ à¤¨à¤¿à¤·à¥à¤•à¥à¤°à¤¿à¤¯à¤¤à¤¾",
        "Deactivate Account": "à¤–à¤¾à¤¤à¤¾ à¤¨à¤¿à¤·à¥à¤•à¥à¤°à¤¿à¤¯ à¤•à¤°à¥‡à¤‚",
        "Email Notifications": "à¤ˆà¤®à¥‡à¤² à¤¸à¥‚à¤šà¤¨à¤¾à¤à¤‚",
        "SMS Notifications": "à¤à¤¸à¤à¤®à¤à¤¸ à¤¸à¥‚à¤šà¤¨à¤¾à¤à¤‚",
        "Dashboard Layout": "à¤¡à¥ˆà¤¶à¤¬à¥‹à¤°à¥à¤¡ à¤²à¥‡à¤†à¤‰à¤Ÿ",
        "Card View": "à¤•à¤¾à¤°à¥à¤¡ à¤¦à¥ƒà¤¶à¥à¤¯",
        "List View": "à¤¸à¥‚à¤šà¥€ à¤¦à¥ƒà¤¶à¥à¤¯",
        "Compact View": "à¤•à¥‰à¤®à¥à¤ªà¥ˆà¤•à¥à¤Ÿ à¤¦à¥ƒà¤¶à¥à¤¯",
        "Theme Selection": "à¤¥à¥€à¤® à¤šà¤¯à¤¨",
        "Light Theme": "à¤²à¤¾à¤‡à¤Ÿ à¤¥à¥€à¤®",
        "Dark Theme": "à¤¡à¤¾à¤°à¥à¤• à¤¥à¥€à¤®",
        "Save Preferences": "à¤ªà¥à¤°à¤¾à¤¥à¤®à¤¿à¤•à¤¤à¤¾à¤à¤‚ à¤¸à¤¹à¥‡à¤œà¥‡à¤‚",
        "Reset": "à¤°à¥€à¤¸à¥‡à¤Ÿ",
        "Bank Account Information": "à¤¬à¥ˆà¤‚à¤• à¤–à¤¾à¤¤à¤¾ à¤œà¤¾à¤¨à¤•à¤¾à¤°à¥€",
        "Account Holder Name": "à¤–à¤¾à¤¤à¤¾ à¤§à¤¾à¤°à¤• à¤•à¤¾ à¤¨à¤¾à¤®",
        "Bank Name": "à¤¬à¥ˆà¤‚à¤• à¤•à¤¾ à¤¨à¤¾à¤®",
        "Branch Name": "à¤¶à¤¾à¤–à¤¾ à¤•à¤¾ à¤¨à¤¾à¤®",
        "Account Number": "à¤–à¤¾à¤¤à¤¾ à¤¸à¤‚à¤–à¥à¤¯à¤¾",
        "IFSC Code": "IFSC à¤•à¥‹à¤¡",
        "Account Type": "à¤–à¤¾à¤¤à¤¾ à¤ªà¥à¤°à¤•à¤¾à¤°",
        "Savings Account": "à¤¬à¤šà¤¤ à¤–à¤¾à¤¤à¤¾",
        "Current Account": "à¤šà¤¾à¤²à¥‚ à¤–à¤¾à¤¤à¤¾",
        "Verification Status": "à¤¸à¤¤à¥à¤¯à¤¾à¤ªà¤¨ à¤¸à¥à¤¥à¤¿à¤¤à¤¿",
        "Verified": "à¤¸à¤¤à¥à¤¯à¤¾à¤ªà¤¿à¤¤",
        "Bank Account Verified": "à¤¬à¥ˆà¤‚à¤• à¤–à¤¾à¤¤à¤¾ à¤¸à¤¤à¥à¤¯à¤¾à¤ªà¤¿à¤¤",
        "Profile information successfully updated!": "à¤ªà¥à¤°à¥‹à¤«à¤¼à¤¾à¤‡à¤² à¤œà¤¾à¤¨à¤•à¤¾à¤°à¥€ à¤¸à¤«à¤²à¤¤à¤¾à¤ªà¥‚à¤°à¥à¤µà¤• à¤…à¤ªà¤¡à¥‡à¤Ÿ à¤•à¥€ à¤—à¤ˆ!",
        "Bank account details successfully saved.": "à¤¬à¥ˆà¤‚à¤• à¤–à¤¾à¤¤à¤¾ à¤µà¤¿à¤µà¤°à¤£ à¤¸à¤«à¤²à¤¤à¤¾à¤ªà¥‚à¤°à¥à¤µà¤• à¤¸à¤¹à¥‡à¤œà¥‡ à¤—à¤à¥¤",
        "Preferences successfully updated and applied across application.": "à¤ªà¥à¤°à¤¾à¤¥à¤®à¤¿à¤•à¤¤à¤¾à¤à¤‚ à¤¸à¤«à¤²à¤¤à¤¾à¤ªà¥‚à¤°à¥à¤µà¤• à¤…à¤ªà¤¡à¥‡à¤Ÿ à¤•à¥€ à¤—à¤ˆà¤‚ à¤”à¤° à¤à¤ªà¥à¤²à¤¿à¤•à¥‡à¤¶à¤¨ à¤ªà¤° à¤²à¤¾à¤—à¥‚ à¤•à¥€ à¤—à¤ˆà¤‚à¥¤"
    }
};

window.applyApplicationLanguage = function(lang) {
    if (!lang) lang = window.APP_LOCALE || 'en';
    if (lang === 'en') return;
    var dict = GMS_I18N[lang];
    if (!dict) return;

    var walker = document.createTreeWalker(
        document.body,
        NodeFilter.SHOW_TEXT,
        {
            acceptNode: function(node) {
                if (!node.nodeValue || !node.nodeValue.trim()) return NodeFilter.FILTER_REJECT;
                var parentTag = node.parentElement ? node.parentElement.tagName.toLowerCase() : '';
                if (parentTag === 'script' || parentTag === 'style' || parentTag === 'textarea' || parentTag === 'code') return NodeFilter.FILTER_REJECT;
                return NodeFilter.FILTER_ACCEPT;
            }
        }
    );

    var textNodes = [];
    while (walker.nextNode()) {
        textNodes.push(walker.currentNode);
    }

    textNodes.forEach(function(node) {
        var trimmed = node.nodeValue.trim();
        if (dict[trimmed]) {
            node.nodeValue = node.nodeValue.replace(trimmed, dict[trimmed]);
        }
    });

    document.querySelectorAll('input[placeholder]').forEach(function(el) {
        var ph = el.getAttribute('placeholder');
        if (ph && dict[ph.trim()]) {
            el.setAttribute('placeholder', dict[ph.trim()]);
        }
    });
};

document.addEventListener('DOMContentLoaded', function() {
    if (window.APP_LOCALE && window.APP_LOCALE !== 'en') {
        window.applyApplicationLanguage(window.APP_LOCALE);
    }
});
</script>

<g:if test="${session.loggedInUser}">
    <!-- 5-Minute Inactivity Session Monitor (Auto-logout with OTP requirement) -->
    <script>
    (function() {
        var INACTIVITY_TIMEOUT_MS = 5 * 60 * 1000; // 5 minutes
        var STORAGE_KEY = 'gms_last_user_activity';
        localStorage.setItem(STORAGE_KEY, Date.now().toString());

        function markUserActive() {
            localStorage.setItem(STORAGE_KEY, Date.now().toString());
        }

        var activityEvents = ['mousemove', 'mousedown', 'keydown', 'scroll', 'touchstart', 'click'];
        activityEvents.forEach(function(evt) {
            window.addEventListener(evt, markUserActive, { passive: true });
        });

        setInterval(function() {
            var lastActivity = parseInt(localStorage.getItem(STORAGE_KEY) || Date.now().toString(), 10);
            var inactiveDuration = Date.now() - lastActivity;
            if (inactiveDuration >= INACTIVITY_TIMEOUT_MS) {
                var logoutUrl = '${createLink(controller: "auth", action: "inactivityLogout")}?uid=' + encodeURIComponent('${session.loggedInUser?.id ?: ""}') + '&username=' + encodeURIComponent('${session.loggedInUser?.username ?: ""}');
                window.location.href = logoutUrl;
            }
        }, 5000);
    })();
    </script>
</g:if>
</body>
</html>


