<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>E-Sevai Portal | Integrated Citizen Services</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"/>
    <style>
        :root {
            --navy-900: #0f172a;
            --navy-800: #1e293b;
            --blue-600: #2563eb;
            --blue-700: #1d4ed8;
            --teal-600: #0d9488;
            --teal-500: #14b8a6;
            --amber-500: #f59e0b;
            --slate-50: #f8fafc;
            --slate-100: #f1f5f9;
            --slate-200: #e2e8f0;
            --slate-600: #475569;
            --slate-900: #0f172a;
        }
        * {
            box-sizing: border-box;
        }
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', system-ui, -apple-system, Roboto, Arial, sans-serif;
            background-color: var(--slate-50);
            color: var(--slate-900);
            line-height: 1.5;
        }
        a {
            text-decoration: none;
            color: inherit;
        }
        .container {
            max-width: 1180px;
            margin: 0 auto;
            padding: 0 20px;
            width: 100%;
        }

        /* 1. Top Utility Bar */
        .utility-bar {
            background: var(--navy-900);
            color: #cbd5e1;
            font-size: 12px;
            padding: 7px 0;
            border-bottom: 1px solid rgba(255,255,255,0.08);
        }
        .utility-inner {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 8px;
        }
        .utility-left {
            display: flex;
            align-items: center;
            gap: 16px;
        }
        .utility-left span i {
            color: var(--teal-500);
            margin-right: 4px;
        }
        .utility-right {
            display: flex;
            align-items: center;
            gap: 14px;
        }
        .utility-right a:hover {
            color: #ffffff;
        }

        /* 2. Sticky Modern Navbar */
        .navbar {
            background: #ffffff;
            border-bottom: 1px solid var(--slate-200);
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 2px 10px rgba(15, 23, 42, 0.04);
        }
        .nav-inner {
            display: flex;
            align-items: center;
            justify-content: space-between;
            height: 70px;
        }
        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .brand-icon {
            width: 42px;
            height: 42px;
            border-radius: 10px;
            background: linear-gradient(135deg, var(--blue-600), var(--teal-600));
            color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            box-shadow: 0 4px 10px rgba(37, 99, 235, 0.25);
        }
        .brand-text h1 {
            margin: 0;
            font-size: 18px;
            font-weight: 800;
            color: var(--navy-900);
            letter-spacing: -0.3px;
        }
        .brand-text span {
            font-size: 11px;
            color: var(--slate-600);
            font-weight: 600;
            display: block;
        }
        .nav-links {
            display: flex;
            align-items: center;
            gap: 24px;
            list-style: none;
            margin: 0;
            padding: 0;
        }
        .nav-links a {
            font-size: 14px;
            font-weight: 600;
            color: var(--slate-600);
            transition: color 0.2s;
        }
        .nav-links a:hover, .nav-links a.active {
            color: var(--blue-600);
        }
        .nav-actions {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .btn-outline {
            padding: 8px 16px;
            border-radius: 8px;
            border: 1.5px solid var(--slate-200);
            font-size: 13.5px;
            font-weight: 600;
            color: var(--navy-900);
            background: #ffffff;
            transition: all 0.2s;
        }
        .btn-outline:hover {
            border-color: var(--blue-600);
            color: var(--blue-600);
        }
        .btn-primary {
            padding: 9px 18px;
            border-radius: 8px;
            background: var(--blue-600);
            color: #ffffff;
            font-size: 13.5px;
            font-weight: 600;
            border: none;
            cursor: pointer;
            transition: background 0.2s;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .btn-primary:hover {
            background: var(--blue-700);
        }

        /* 3. Modern Asymmetric Hero Section */
        .hero-section {
            background: linear-gradient(135deg, #0f172a 0%, #1e3a8a 55%, #0f766e 100%);
            color: #ffffff;
            padding: 56px 0 76px 0;
            position: relative;
            overflow: hidden;
        }
        .hero-grid {
            display: grid;
            grid-template-columns: 1.15fr 0.85fr;
            gap: 36px;
            align-items: center;
        }
        .hero-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: rgba(20, 184, 166, 0.18);
            border: 1px solid rgba(20, 184, 166, 0.45);
            color: #5eead4;
            padding: 5px 12px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 600;
            margin-bottom: 16px;
        }
        .hero-title {
            font-size: 38px;
            font-weight: 800;
            line-height: 1.18;
            margin: 0 0 14px 0;
            letter-spacing: -0.5px;
        }
        .hero-desc {
            font-size: 15.5px;
            color: #cbd5e1;
            margin: 0 0 24px 0;
            max-width: 560px;
        }
        .hero-search-box {
            display: flex;
            background: #ffffff;
            padding: 6px;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            max-width: 520px;
            margin-bottom: 22px;
        }
        .hero-search-box input {
            flex: 1;
            border: none;
            outline: none;
            padding: 10px 14px;
            font-size: 14px;
            color: var(--slate-900);
            border-radius: 6px;
        }
        .hero-cta-row {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }
        .btn-teal {
            background: var(--teal-600);
            color: #ffffff;
            padding: 10px 20px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        .btn-teal:hover {
            background: #0f766e;
        }
        .btn-glass {
            background: rgba(255,255,255,0.12);
            border: 1px solid rgba(255,255,255,0.28);
            color: #ffffff;
            padding: 10px 20px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        .btn-glass:hover {
            background: rgba(255,255,255,0.2);
        }

        /* Hero Right Interactive Slider Card */
        .hero-card-slider {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.18);
            border-radius: 16px;
            padding: 28px;
            position: relative;
            min-height: 270px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .hero-slide {
            display: none;
        }
        .hero-slide.active {
            display: block;
            animation: fadeIn 0.4s ease;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(4px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .slide-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            background: rgba(255,255,255,0.15);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            color: #5eead4;
            margin-bottom: 14px;
        }
        .hero-slide h3 {
            margin: 0 0 8px 0;
            font-size: 20px;
            font-weight: 700;
        }
        .hero-slide p {
            margin: 0 0 18px 0;
            font-size: 13.5px;
            color: #e2e8f0;
            line-height: 1.55;
        }
        .slide-controls {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: 12px;
            padding-top: 14px;
            border-top: 1px solid rgba(255,255,255,0.12);
        }
        .slide-dots {
            display: flex;
            gap: 6px;
        }
        .dot-btn {
            width: 24px;
            height: 6px;
            border-radius: 999px;
            background: rgba(255,255,255,0.28);
            border: none;
            cursor: pointer;
            transition: all 0.2s;
        }
        .dot-btn.active {
            background: var(--teal-500);
            width: 36px;
        }
        .arrow-group {
            display: flex;
            gap: 6px;
        }
        .arrow-btn {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            border: 1px solid rgba(255,255,255,0.3);
            background: transparent;
            color: #ffffff;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .arrow-btn:hover {
            background: rgba(255,255,255,0.2);
        }

        /* 4. Overlapping Stats Strip */
        .stats-strip {
            margin-top: -38px;
            position: relative;
            z-index: 10;
            margin-bottom: 42px;
        }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
        }
        .stat-card {
            background: #ffffff;
            border: 1px solid var(--slate-200);
            border-radius: 12px;
            padding: 18px 20px;
            box-shadow: 0 8px 20px rgba(15, 23, 42, 0.06);
            display: flex;
            align-items: center;
            gap: 14px;
        }
        .stat-icon {
            width: 44px;
            height: 44px;
            border-radius: 10px;
            background: #eff6ff;
            color: var(--blue-600);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            flex-shrink: 0;
        }
        .stat-card:nth-child(2) .stat-icon { background: #f0fdfa; color: var(--teal-600); }
        .stat-card:nth-child(3) .stat-icon { background: #fffbeb; color: var(--amber-500); }
        .stat-card:nth-child(4) .stat-icon { background: #f5f3ff; color: #7c3aed; }
        .stat-val {
            font-size: 20px;
            font-weight: 800;
            color: var(--navy-900);
            line-height: 1.2;
        }
        .stat-lbl {
            font-size: 12px;
            color: var(--slate-600);
            font-weight: 500;
        }

        /* 5. Section Headers */
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            margin-bottom: 22px;
        }
        .section-header h2 {
            margin: 0 0 4px 0;
            font-size: 24px;
            font-weight: 800;
            color: var(--navy-900);
        }
        .section-header p {
            margin: 0;
            font-size: 14px;
            color: var(--slate-600);
        }

        /* 6. 3-Column Service Directory */
        .services-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 48px;
        }
        .service-card {
            background: #ffffff;
            border: 1px solid var(--slate-200);
            border-top: 4px solid var(--blue-600);
            border-radius: 12px;
            padding: 22px;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .service-card:nth-child(even) {
            border-top-color: var(--teal-600);
        }
        .service-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 24px rgba(15, 23, 42, 0.08);
        }
        .service-card-head {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 14px;
        }
        .service-card-head i {
            font-size: 22px;
            color: var(--blue-600);
            background: #eff6ff;
            padding: 10px;
            border-radius: 10px;
        }
        .service-card:nth-child(even) .service-card-head i {
            color: var(--teal-600);
            background: #f0fdfa;
        }
        .service-card-head h3 {
            margin: 0;
            font-size: 16.5px;
            font-weight: 700;
            color: var(--navy-900);
        }
        .service-list {
            list-style: none;
            margin: 0;
            padding: 0;
        }
        .service-list li {
            padding: 7px 0;
            border-bottom: 1px solid var(--slate-100);
            font-size: 13.5px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .service-list li:last-child {
            border-bottom: none;
        }
        .service-list a {
            color: var(--slate-600);
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
            width: 100%;
        }
        .service-list a:hover {
            color: var(--blue-600);
        }

        /* 7. Two-Column Updates & Schedule Section */
        .split-section {
            display: grid;
            grid-template-columns: 1.55fr 1fr;
            gap: 24px;
            margin-bottom: 52px;
        }
        .panel-card {
            background: #ffffff;
            border: 1px solid var(--slate-200);
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(15, 23, 42, 0.04);
        }
        .tab-bar {
            display: flex;
            background: var(--slate-100);
            border-bottom: 1px solid var(--slate-200);
            padding: 6px 8px 0 8px;
            gap: 6px;
        }
        .tab-btn {
            padding: 10px 16px;
            border: none;
            background: transparent;
            font-size: 13.5px;
            font-weight: 600;
            color: var(--slate-600);
            cursor: pointer;
            border-radius: 8px 8px 0 0;
        }
        .tab-btn.active {
            background: #ffffff;
            color: var(--blue-600);
            border: 1px solid var(--slate-200);
            border-bottom-color: #ffffff;
            margin-bottom: -1px;
        }
        .tab-content {
            display: none;
            padding: 18px;
        }
        .tab-content.active {
            display: block;
        }
        .notice-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid var(--slate-100);
            gap: 12px;
        }
        .notice-item:last-child {
            border-bottom: none;
        }
        .notice-title {
            font-size: 14px;
            font-weight: 600;
            color: var(--navy-900);
            margin-bottom: 3px;
        }
        .notice-date {
            font-size: 12px;
            color: var(--slate-600);
        }
        .notice-tag {
            font-size: 11.5px;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 999px;
            background: #eff6ff;
            color: var(--blue-600);
            white-space: nowrap;
        }

        .schedule-card {
            padding: 22px;
        }
        .schedule-card h3 {
            margin: 0 0 14px 0;
            font-size: 17px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .schedule-item {
            display: flex;
            justify-content: space-between;
            padding: 10px 12px;
            background: var(--slate-50);
            border-radius: 8px;
            margin-bottom: 8px;
            font-size: 13px;
            border-left: 3px solid var(--teal-600);
        }
        .schedule-time {
            font-weight: 700;
            color: var(--navy-900);
        }

        /* 8. Modern Dark Footer */
        .footer {
            background: var(--navy-900);
            color: #cbd5e1;
            padding: 44px 0 22px 0;
        }
        .footer-grid {
            display: grid;
            grid-template-columns: 1.4fr 1fr 1fr 1fr;
            gap: 28px;
            padding-bottom: 28px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }
        .footer h4 {
            color: #ffffff;
            font-size: 15px;
            font-weight: 700;
            margin: 0 0 14px 0;
        }
        .footer p {
            font-size: 13px;
            color: #94a3b8;
            margin: 0 0 12px 0;
        }
        .footer-links {
            list-style: none;
            margin: 0;
            padding: 0;
        }
        .footer-links li {
            margin-bottom: 8px;
            font-size: 13px;
        }
        .footer-links a:hover {
            color: var(--teal-500);
        }
        .footer-bottom {
            padding-top: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 12.5px;
            color: #94a3b8;
            flex-wrap: wrap;
            gap: 10px;
        }

        @media (max-width: 960px) {
            .hero-grid, .split-section, .footer-grid { grid-template-columns: 1fr; }
            .stats-grid, .services-grid { grid-template-columns: repeat(2, 1fr); }
            .nav-links { display: none; }
        }
        @media (max-width: 580px) {
            .stats-grid, .services-grid { grid-template-columns: 1fr; }
            .hero-title { font-size: 28px; }
        }
    </style>
</head>
<body>

<!-- 1. Top Utility Bar -->
<div class="utility-bar">
    <div class="container utility-inner">
        <div class="utility-left">
            <span><i class="bi bi-telephone-fill"></i> Toll-Free Helpline: <strong>1800-425-1333</strong></span>
            <span><i class="bi bi-clock-fill"></i> Mon - Sat: 09:30 AM - 06:00 PM</span>
        </div>
        <div class="utility-right">
            <a href="${createLink(controller: 'home', action: 'about')}">About Portal</a>
            <a href="${createLink(controller: 'home', action: 'contact')}">Help &amp; Support</a>
        </div>
    </div>
</div>

<!-- 2. Sticky Modern Navbar -->
<nav class="navbar">
    <div class="container nav-inner">
        <a href="${createLink(uri: '/')}" class="brand">
            <div class="brand-icon"><i class="bi bi-globe2"></i></div>
            <div class="brand-text">
                <h1>E-Sevai Portal</h1>
                <span>Integrated Citizen Services</span>
            </div>
        </a>

        <ul class="nav-links">
            <li><a href="${createLink(uri: '/')}" class="active">Home</a></li>
            <li><a href="#services">Citizen Services</a></li>
            <li><a href="#updates">Circulars &amp; Updates</a></li>
            <li><a href="${createLink(controller: 'user', action: 'register')}">Shop Onboarding</a></li>
        </ul>

        <div class="nav-actions">
            <g:if test="${loggedInUser}">
                <a href="${createLink(controller: 'home', action: 'dashboard')}" class="btn-primary">
                    <i class="bi bi-speedometer2"></i> Dashboard
                </a>
                <a href="${createLink(controller: 'auth', action: 'logout')}" class="btn-outline">Logout</a>
            </g:if>
            <g:else>
                <a href="${createLink(controller: 'auth', action: 'login')}" class="btn-outline">Portal Login</a>
                <a href="${createLink(controller: 'user', action: 'register')}" class="btn-primary">
                    <i class="bi bi-shop"></i> Register Shop
                </a>
            </g:else>
        </div>
    </div>
</nav>

<!-- 3. Asymmetric Modern Hero Section -->
<section class="hero-section">
    <div class="container hero-grid">
        <div>
            <div class="hero-badge">
                <i class="bi bi-shield-check"></i> Official Citizen Services &amp; Center Management
            </div>
            <h2 class="hero-title">Fast, Transparent Digital Services for Every Citizen</h2>
            <p class="hero-desc">
                Access revenue certificates, welfare schemes, land records, and utility payments through authorized E-Sevai Maiyam centers.
            </p>

            <form action="${createLink(controller: 'auth', action: 'login')}" method="GET" class="hero-search-box">
                <input type="text" placeholder="Enter Application ID or Certificate Number to track..." />
                <button type="submit" class="btn-primary">
                    <i class="bi bi-search"></i> Track
                </button>
            </form>

            <div class="hero-cta-row">
                <a href="${createLink(controller: 'user', action: 'register')}" class="btn-teal">
                    <i class="bi bi-plus-circle"></i> New Shop Registration
                </a>
                <a href="${createLink(controller: 'auth', action: 'login')}" class="btn-glass">
                    <i class="bi bi-person-badge"></i> Owner / Employee Login
                </a>
            </div>
        </div>

        <!-- Right Interactive Feature Slider -->
        <div class="hero-card-slider" id="heroSlider">
            <div class="hero-slide active">
                <div class="slide-icon"><i class="bi bi-shop-window"></i></div>
                <h3>1. Shop Onboarding &amp; Approval</h3>
                <p>E-Sevai shop owners can register online, verify via 6-digit email OTP, select a subscription plan, and receive instant Admin approval.</p>
                <a href="${createLink(controller: 'user', action: 'register')}" style="color: #5eead4; font-weight: 600; font-size: 13.5px;">Start Registration &rarr;</a>
            </div>
            <div class="hero-slide">
                <div class="slide-icon"><i class="bi bi-people"></i></div>
                <h3>2. Shop Owner &amp; Staff Roles</h3>
                <p>Dedicated role-based access for Portal Administrators, E-Sevai Shop Owners, and Counter Employees to execute daily job orders.</p>
                <a href="${createLink(controller: 'auth', action: 'login')}" style="color: #5eead4; font-weight: 600; font-size: 13.5px;">Sign In to Workspace &rarr;</a>
            </div>
            <div class="hero-slide">
                <div class="slide-icon"><i class="bi bi-shield-lock"></i></div>
                <h3>3. Enterprise Security &amp; 2FA</h3>
                <p>Protected with PBKDF2 password hashing, 5-minute inactivity session timeout, and real-time login &amp; activity audit trails.</p>
                <a href="${createLink(controller: 'auth', action: 'login')}" style="color: #5eead4; font-weight: 600; font-size: 13.5px;">Secure Login &rarr;</a>
            </div>

            <div class="slide-controls">
                <div class="slide-dots">
                    <button class="dot-btn active" onclick="goToSlide(0)" aria-label="Slide 1"></button>
                    <button class="dot-btn" onclick="goToSlide(1)" aria-label="Slide 2"></button>
                    <button class="dot-btn" onclick="goToSlide(2)" aria-label="Slide 3"></button>
                </div>
                <div class="arrow-group">
                    <button class="arrow-btn" onclick="changeSlide(-1)" aria-label="Previous"><i class="bi bi-chevron-left"></i></button>
                    <button class="arrow-btn" onclick="changeSlide(1)" aria-label="Next"><i class="bi bi-chevron-right"></i></button>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- 4. Overlapping Stats Strip -->
<section class="stats-strip">
    <div class="container stats-grid">
        <div class="stat-card">
            <div class="stat-icon"><i class="bi bi-building-check"></i></div>
            <div>
                <div class="stat-val">12,450+</div>
                <div class="stat-lbl">Active E-Sevai Centers</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon"><i class="bi bi-file-earmark-check"></i></div>
            <div>
                <div class="stat-val">45+</div>
                <div class="stat-lbl">Online Citizen Services</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon"><i class="bi bi-lightning-charge"></i></div>
            <div>
                <div class="stat-val">99.8%</div>
                <div class="stat-lbl">Portal Availability</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon"><i class="bi bi-headset"></i></div>
            <div>
                <div class="stat-val">24x7</div>
                <div class="stat-lbl">Helpdesk Support</div>
            </div>
        </div>
    </div>
</section>

<!-- 5. 3-Column Service Directory -->
<section class="container" id="services">
    <div class="section-header">
        <div>
            <h2>Citizen Service Categories</h2>
            <p>Select a category below or log in to initiate a new service job order</p>
        </div>
        <a href="${createLink(controller: 'auth', action: 'login')}" class="btn-outline">View All Services &rarr;</a>
    </div>

    <div class="services-grid">
        <div class="service-card">
            <div class="service-card-head">
                <i class="bi bi-file-earmark-text"></i>
                <h3>Revenue Certificates</h3>
            </div>
            <ul class="service-list">
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> Community Certificate</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> Income Certificate</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> Nativity Certificate</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> First Graduate Certificate</a></li>
            </ul>
        </div>

        <div class="service-card">
            <div class="service-card-head">
                <i class="bi bi-people"></i>
                <h3>Welfare Schemes</h3>
            </div>
            <ul class="service-list">
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> Old Age Pension (OAP)</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> Marriage Assistance Scheme</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> Destitute Widow Pension</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> Differently Abled Aid</a></li>
            </ul>
        </div>

        <div class="service-card">
            <div class="service-card-head">
                <i class="bi bi-credit-card"></i>
                <h3>Utility &amp; Bill Payments</h3>
            </div>
            <ul class="service-list">
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> TNEB Electricity Bill</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> Metro Water &amp; Property Tax</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> Traffic E-Challan Payment</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> Municipal Fee Collection</a></li>
            </ul>
        </div>

        <div class="service-card">
            <div class="service-card-head">
                <i class="bi bi-map"></i>
                <h3>Land Records</h3>
            </div>
            <ul class="service-list">
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> Patta / Chitta Extract</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> FMB Sketch Download</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> Patta Transfer Application</a></li>
            </ul>
        </div>

        <div class="service-card">
            <div class="service-card-head">
                <i class="bi bi-card-checklist"></i>
                <h3>Civil Supplies / Ration</h3>
            </div>
            <ul class="service-list">
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> New Smart Ration Card</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> Add / Remove Family Member</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> Address Change Request</a></li>
            </ul>
        </div>

        <div class="service-card">
            <div class="service-card-head">
                <i class="bi bi-award"></i>
                <h3>Licenses &amp; Permits</h3>
            </div>
            <ul class="service-list">
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> MSME / Udyam Registration</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> FSSAI Food License</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'login')}"><i class="bi bi-chevron-right"></i> Trade &amp; Shop Act License</a></li>
            </ul>
        </div>
    </div>
</section>

<!-- 6. Two-Column Updates & Schedule Section -->
<section class="container split-section" id="updates">
    <div class="panel-card">
        <div class="tab-bar">
            <button class="tab-btn active" onclick="switchTab('circulars', this)">Latest Circulars</button>
            <button class="tab-btn" onclick="switchTab('notifications', this)">Notifications</button>
            <button class="tab-btn" onclick="switchTab('tenders', this)">G.O.s &amp; Tenders</button>
        </div>

        <div id="tab-circulars" class="tab-content active">
            <div class="notice-item">
                <div>
                    <div class="notice-title">Revised guidelines for E-Sevai Shop Owner onboarding &amp; OTP verification</div>
                    <div class="notice-date">Published: 02 Dec 2026</div>
                </div>
                <a href="${createLink(controller: 'user', action: 'register')}" class="notice-tag">Apply</a>
            </div>
            <div class="notice-item">
                <div>
                    <div class="notice-title">Mandatory 5-minute inactivity session timeout enabled for all operator accounts</div>
                    <div class="notice-date">Published: 28 Nov 2026</div>
                </div>
                <a href="${createLink(controller: 'auth', action: 'login')}" class="notice-tag">Security</a>
            </div>
            <div class="notice-item">
                <div>
                    <div class="notice-title">Updated service charge &amp; GST mapping for Revenue Certificates</div>
                    <div class="notice-date">Published: 20 Nov 2026</div>
                </div>
                <span class="notice-tag">Circular</span>
            </div>
        </div>

        <div id="tab-notifications" class="tab-content">
            <div class="notice-item">
                <div>
                    <div class="notice-title">Special camp for First Graduate &amp; Income Certificates across all districts</div>
                    <div class="notice-date">Published: 01 Dec 2026</div>
                </div>
                <span class="notice-tag">Camp</span>
            </div>
            <div class="notice-item">
                <div>
                    <div class="notice-title">Scheduled maintenance window for payment gateway reconciliation</div>
                    <div class="notice-date">Published: 25 Nov 2026</div>
                </div>
                <span class="notice-tag">Notice</span>
            </div>
        </div>

        <div id="tab-tenders" class="tab-content">
            <div class="notice-item">
                <div>
                    <div class="notice-title">G.O. (Ms) No. 142 - Expansion of E-Sevai Maiyam Centers in Rural Taluks</div>
                    <div class="notice-date">Last Date: 15 Dec 2026, 05:00 PM</div>
                </div>
                <a href="${createLink(controller: 'user', action: 'register')}" class="notice-tag">Open</a>
            </div>
        </div>
    </div>

    <div class="panel-card schedule-card">
        <h3><i class="bi bi-calendar2-week" style="color: var(--teal-600);"></i> Counter Schedules</h3>
        <div class="schedule-item">
            <span class="schedule-time">09:30 AM</span>
            <span>Center Opening &amp; Sync</span>
        </div>
        <div class="schedule-item">
            <span class="schedule-time">10:00 AM</span>
            <span>Certificate Filing</span>
        </div>
        <div class="schedule-item">
            <span class="schedule-time">02:00 PM</span>
            <span>Welfare &amp; Land Camp</span>
        </div>
        <div class="schedule-item">
            <span class="schedule-time">05:30 PM</span>
            <span>Payment Reconciliation</span>
        </div>
    </div>
</section>

<!-- 7. Modern Dark Footer -->
<footer class="footer">
    <div class="container">
        <div class="footer-grid">
            <div>
                <h4>E-Sevai Portal</h4>
                <p>An integrated digital platform connecting citizens, E-Sevai Maiyam shop owners, and administrators for seamless public service delivery.</p>
            </div>
            <div>
                <h4>Citizen Services</h4>
                <ul class="footer-links">
                    <li><a href="${createLink(controller: 'auth', action: 'login')}">Revenue Certificates</a></li>
                    <li><a href="${createLink(controller: 'auth', action: 'login')}">Welfare Schemes</a></li>
                    <li><a href="${createLink(controller: 'auth', action: 'login')}">Land Records</a></li>
                    <li><a href="${createLink(controller: 'auth', action: 'login')}">Utility Payments</a></li>
                </ul>
            </div>
            <div>
                <h4>Portal Access</h4>
                <ul class="footer-links">
                    <li><a href="${createLink(controller: 'auth', action: 'login')}">Admin / Owner Login</a></li>
                    <li><a href="${createLink(controller: 'user', action: 'register')}">Register E-Sevai Shop</a></li>
                    <li><a href="${createLink(controller: 'auth', action: 'forgotPassword')}">Forgot Password</a></li>
                </ul>
            </div>
            <div>
                <h4>Support</h4>
                <ul class="footer-links">
                    <li><a href="${createLink(controller: 'home', action: 'about')}">About Portal</a></li>
                    <li><a href="${createLink(controller: 'home', action: 'contact')}">Contact Us</a></li>
                    <li>Helpline: 1800-425-1333</li>
                </ul>
            </div>
        </div>

        <div class="footer-bottom">
            <span>&copy; ${new java.text.SimpleDateFormat('yyyy').format(new Date())} E-Sevai Citizen Services Portal. All Rights Reserved.</span>
            <span>Best viewed in Chrome, Edge &amp; Firefox</span>
        </div>
    </div>
</footer>

<script>
    var currentSlide = 0;
    var slides = document.querySelectorAll('#heroSlider .hero-slide');
    var dots = document.querySelectorAll('#heroSlider .dot-btn');

    function showSlide(index) {
        if (index >= slides.length) currentSlide = 0;
        else if (index < 0) currentSlide = slides.length - 1;
        else currentSlide = index;

        for (var i = 0; i < slides.length; i++) {
            slides[i].classList.remove('active');
            dots[i].classList.remove('active');
        }
        slides[currentSlide].classList.add('active');
        dots[currentSlide].classList.add('active');
    }

    function changeSlide(step) {
        showSlide(currentSlide + step);
    }

    function goToSlide(index) {
        showSlide(index);
    }

    setInterval(function() {
        changeSlide(1);
    }, 5000);

    function switchTab(tabId, btn) {
        var panels = document.querySelectorAll('.tab-content');
        var buttons = document.querySelectorAll('.tab-btn');
        for (var i = 0; i < panels.length; i++) {
            panels[i].classList.remove('active');
        }
        for (var j = 0; j < buttons.length; j++) {
            buttons[j].classList.remove('active');
        }
        document.getElementById('tab-' + tabId).classList.add('active');
        btn.classList.add('active');
    }
</script>

</body>
</html>
