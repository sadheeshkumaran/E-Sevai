<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>E-Sevai Portal | Integrated Citizen Services</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"/>
    <style>
        * {
            box-sizing: border-box;
        }
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background-color: #fdf6ec;
            background-image: radial-gradient(#e8d5b7 1px, transparent 1px);
            background-size: 20px 20px;
            color: #2e2f2f;
        }
        a {
            text-decoration: none;
            color: inherit;
        }
        .container-1002 {
            max-width: 1002px;
            margin: 0 auto;
            width: 100%;
        }

        /* 1. Top Brand Header Banner */
        .top-header-band {
            background: linear-gradient(180deg, #ffcf40 0%, #f59e0b 45%, #d97706 100%);
            position: relative;
            border-bottom: 4px solid #ffffff;
            box-shadow: 0 2px 8px rgba(0,0,0,0.15);
        }
        .top-header-band::after {
            content: "";
            position: absolute;
            bottom: -10px;
            left: 0;
            right: 0;
            height: 10px;
            background: radial-gradient(circle at 10px 0, transparent 6px, #ffffff 6.5px);
            background-size: 20px 10px;
            z-index: 2;
        }
        .head-tbl {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 16px 14px;
            min-height: 138px;
        }
        .header-emblem {
            width: 96px;
            height: 96px;
            border-radius: 50%;
            background: #fff8e7;
            border: 3px solid #7b0406;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
            flex-shrink: 0;
            color: #7b0406;
            font-weight: bold;
            text-align: center;
        }
        .header-emblem i {
            font-size: 38px;
        }
        .header-emblem span {
            font-size: 10px;
            letter-spacing: 0.5px;
            margin-top: 2px;
        }
        .header-title-wrap {
            text-align: center;
            padding: 0 16px;
        }
        .header-title-ta {
            font-size: 22px;
            font-weight: 800;
            color: #7b0406;
            text-shadow: 1px 1px 0px rgba(255,255,255,0.7);
            margin-bottom: 4px;
        }
        .header-title-en {
            font-size: 26px;
            font-weight: 800;
            color: #ffffff;
            text-shadow: 2px 2px 4px rgba(123, 4, 6, 0.85);
            letter-spacing: 0.5px;
            margin: 0;
        }
        .header-subtitle {
            font-size: 12px;
            font-weight: 700;
            color: #4a0404;
            margin-top: 4px;
            letter-spacing: 0.4px;
        }
        .header-right-badge {
            width: 112px;
            height: 92px;
            background: rgba(255, 255, 255, 0.9);
            border: 2px solid #c74a02;
            border-radius: 10px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 6px;
            text-align: center;
            box-shadow: 0 3px 8px rgba(0,0,0,0.18);
            flex-shrink: 0;
        }
        .header-right-badge i {
            font-size: 28px;
            color: #c74a02;
        }
        .header-right-badge .badge-txt {
            font-size: 10px;
            font-weight: 800;
            color: #7b0406;
            margin-top: 4px;
            line-height: 1.2;
        }

        /* 2. Primary Navigation Bar */
        .nav-band {
            background: linear-gradient(180deg, #b22f30 0%, #7b0406 100%);
            border-top: 3px solid #f59e0b;
            border-bottom: 3px solid #f59e0b;
            margin-top: 6px;
        }
        .nav-menu {
            display: flex;
            align-items: center;
            list-style: none;
            margin: 0;
            padding: 0;
            flex-wrap: wrap;
        }
        .nav-menu li {
            border-right: 1px solid rgba(255,255,255,0.22);
        }
        .nav-menu li:last-child {
            border-right: none;
        }
        .nav-menu li a {
            display: flex;
            align-items: center;
            gap: 5px;
            padding: 9px 13px;
            color: #ffffff;
            font-size: 11.5px;
            font-weight: 700;
            transition: background 0.2s;
            white-space: nowrap;
        }
        .nav-menu li a:hover, .nav-menu li a.active-nav {
            background: #c74a02;
        }
        .nav-auth-highlight {
            background: #ea7633;
        }

        /* 3. Split Hero & Image Slider */
        .hero-band {
            background: linear-gradient(135deg, #4a0404 0%, #7b0406 50%, #3b0202 100%);
            padding: 12px 0;
        }
        .hero-grid {
            display: grid;
            grid-template-columns: 300px 1fr;
            gap: 10px;
            align-items: stretch;
        }
        .hero-left-card {
            background: radial-gradient(circle at center, #ffcf40 0%, #ea7633 65%, #7b0406 100%);
            border: 2px solid #f59e0b;
            border-radius: 6px;
            padding: 18px 14px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: #ffffff;
            min-height: 310px;
            box-shadow: inset 0 0 24px rgba(0,0,0,0.3);
        }
        .hero-left-card .civic-icon {
            width: 84px;
            height: 84px;
            border-radius: 50%;
            background: #ffffff;
            color: #c74a02;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 42px;
            margin-bottom: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
        }
        .hero-left-card h2 {
            margin: 0 0 6px 0;
            font-size: 19px;
            font-weight: 800;
            text-shadow: 1px 1px 3px rgba(0,0,0,0.7);
        }
        .hero-left-card p {
            margin: 0 0 14px 0;
            font-size: 12px;
            color: #fff8e7;
            line-height: 1.45;
        }
        .hero-cta-btn {
            display: inline-block;
            background: linear-gradient(180deg, #ff8d42 0%, #d3641d 100%);
            color: #ffffff;
            padding: 8px 16px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 700;
            border: 1px solid #ffffff;
            box-shadow: 0 2px 6px rgba(0,0,0,0.3);
        }
        .hero-cta-btn:hover {
            background: #b22f30;
        }

        /* Skitter-style Carousel */
        .hero-slider {
            position: relative;
            border: 2px solid #f59e0b;
            border-radius: 6px;
            overflow: hidden;
            min-height: 310px;
            background: #1e1b18;
        }
        .slide {
            display: none;
            height: 310px;
            padding: 28px 36px;
            color: #ffffff;
            position: relative;
            flex-direction: column;
            justify-content: center;
        }
        .slide.active {
            display: flex;
            animation: fadeSlide 0.5s ease-in-out;
        }
        @keyframes fadeSlide {
            from { opacity: 0.4; }
            to { opacity: 1; }
        }
        .slide-1 { background: linear-gradient(120deg, #7b0406 0%, #c74a02 60%, #ea7633 100%); }
        .slide-2 { background: linear-gradient(120deg, #1e3a8a 0%, #0284c7 65%, #38bdf8 100%); }
        .slide-3 { background: linear-gradient(120deg, #064e3b 0%, #059669 65%, #34d399 100%); }
        .slide-4 { background: linear-gradient(120deg, #78350f 0%, #d97706 65%, #fbbf24 100%); }
        .slide-5 { background: linear-gradient(120deg, #4c1d95 0%, #7c3aed 65%, #a78bfa 100%); }

        .slide-tag {
            display: inline-block;
            background: rgba(255,255,255,0.2);
            border: 1px solid rgba(255,255,255,0.45);
            padding: 4px 10px;
            border-radius: 4px;
            font-size: 11px;
            font-weight: 700;
            width: fit-content;
            margin-bottom: 10px;
            text-transform: uppercase;
        }
        .slide h3 {
            margin: 0 0 10px 0;
            font-size: 25px;
            font-weight: 800;
            text-shadow: 1px 1px 4px rgba(0,0,0,0.4);
        }
        .slide p {
            margin: 0 0 18px 0;
            font-size: 14px;
            max-width: 520px;
            line-height: 1.5;
            color: #f8fafc;
        }
        .slider-arrow {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            background: rgba(0,0,0,0.5);
            color: #ffffff;
            border: 1px solid rgba(255,255,255,0.4);
            width: 32px;
            height: 36px;
            cursor: pointer;
            font-size: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 3;
        }
        .slider-arrow:hover {
            background: #c74a02;
        }
        .slider-prev { left: 8px; }
        .slider-next { right: 8px; }
        .slider-dots {
            position: absolute;
            bottom: 10px;
            left: 50%;
            transform: translateX(-50%);
            display: flex;
            gap: 6px;
            z-index: 3;
        }
        .slider-dot {
            width: 22px;
            height: 22px;
            background: rgba(0,0,0,0.65);
            color: #ffffff;
            font-size: 11px;
            font-weight: 700;
            border: 1px solid #ffffff;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .slider-dot.active {
            background: #ea7633;
            border-color: #ffcf40;
        }

        /* 4. Flash News Marquee Ticker */
        .ticker-band {
            background: #ea7633;
            border-bottom: 2px solid #c74a02;
            height: 32px;
            display: flex;
            align-items: center;
        }
        .ticker-inner {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .flash-badge {
            background: #ffeb3b;
            color: #7b0406;
            font-size: 11px;
            font-weight: 800;
            padding: 3px 9px;
            border-radius: 3px;
            white-space: nowrap;
            text-transform: uppercase;
        }
        .ticker-marquee {
            color: #ffffff;
            font-size: 12px;
            font-weight: 700;
            flex: 1;
        }

        /* 5. Main 4-Column Service & Info Grid */
        .main-content {
            padding: 14px 0 24px 0;
        }
        .grid-4 {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 12px;
            margin-bottom: 14px;
        }
        .tile-stack {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }
        .promo-tile {
            background: linear-gradient(180deg, #ff8d42 0%, #d3641d 100%);
            color: #ffffff;
            border-radius: 4px;
            padding: 10px 12px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            font-size: 12px;
            font-weight: 700;
            border: 1px solid #b54d0c;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            transition: transform 0.15s;
        }
        .promo-tile:hover {
            transform: translateY(-1px);
            background: linear-gradient(180deg, #b22f30 0%, #7b0406 100%);
        }
        .promo-tile.maroon-tile {
            background: linear-gradient(180deg, #b22f30 0%, #7b0406 100%);
            border-color: #5c0204;
        }
        .promo-tile-sub {
            background: #fff3e6;
            color: #7b0406;
            border: 1px solid #ea7633;
            border-radius: 4px;
            padding: 7px 10px;
            font-size: 11.5px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .promo-tile-sub:hover {
            background: #ea7633;
            color: #ffffff;
        }

        /* Service Category Cards */
        .service-block {
            border: 1px solid #d9b99b;
            border-radius: 4px;
            background: #f7e4d9;
            display: flex;
            flex-direction: column;
            overflow: hidden;
            box-shadow: 0 2px 5px rgba(0,0,0,0.06);
        }
        .block-hd {
            background: #c74a02;
            color: #ffffff;
            text-align: center;
            font-size: 13px;
            font-weight: 700;
            padding: 8px 10px;
            text-transform: uppercase;
            letter-spacing: 0.4px;
        }
        .block-banner {
            height: 62px;
            background: linear-gradient(90deg, #7b0406 0%, #ea7633 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #ffeb3b;
            font-size: 26px;
            border-bottom: 2px solid #c74a02;
        }
        .block-body {
            padding: 10px 12px;
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .block-list {
            list-style: none;
            margin: 0;
            padding: 0;
        }
        .block-list li {
            font-size: 12px;
            padding: 4px 0;
            border-bottom: 1px dashed #e0c3ae;
            display: flex;
            align-items: center;
            gap: 6px;
            color: #2e2f2f;
        }
        .block-list li:last-child {
            border-bottom: none;
        }
        .block-list li i {
            color: #c74a02;
            font-size: 11px;
        }
        .block-list li a:hover {
            color: #7b0406;
            text-decoration: underline;
        }
        .more-link {
            text-align: right;
            font-size: 11px;
            font-weight: 700;
            color: #c74a02;
            margin-top: 6px;
            display: block;
        }

        /* Live Updates & Schedule Widgets (Col 4) */
        .widget-box {
            border: 1px solid #c74a02;
            border-radius: 4px;
            background: #fffaf3;
            overflow: hidden;
            display: flex;
            flex-direction: column;
        }
        .widget-hd {
            background: #7b0406;
            color: #ffffff;
            text-align: center;
            font-size: 13px;
            font-weight: 700;
            padding: 8px;
            text-transform: uppercase;
        }
        .widget-body {
            padding: 12px;
            font-size: 12px;
            line-height: 1.5;
        }
        .metric-highlight {
            font-size: 20px;
            font-weight: 800;
            color: #c74a02;
            margin: 6px 0;
        }
        .schedule-row {
            display: flex;
            justify-content: space-between;
            padding: 5px 0;
            border-bottom: 1px dotted #d9b99b;
            font-size: 11.5px;
        }
        .schedule-time {
            font-weight: 700;
            color: #7b0406;
        }

        /* 6. Tabbed Updates / Notifications / Tenders Table */
        .tabs-container {
            margin-top: 8px;
        }
        .tab-buttons {
            display: flex;
            gap: 4px;
        }
        .tab-btn {
            padding: 9px 18px;
            font-family: Verdana, sans-serif;
            font-size: 12px;
            font-weight: 700;
            border: 1px solid #575757;
            border-bottom: none;
            border-radius: 6px 6px 0 0;
            cursor: pointer;
            background: #ea7633;
            color: #ffffff;
        }
        .tab-btn.active {
            background: linear-gradient(180deg, #b22f30 0%, #7b0406 100%);
            color: #ffffff;
        }
        .tab-panel {
            display: none;
            border: 1px solid #575757;
            background: #ffffff;
            max-height: 230px;
            overflow-y: auto;
        }
        .tab-panel.active {
            display: block;
        }
        .updates-table {
            width: 100%;
            border-collapse: collapse;
            font-family: Verdana, sans-serif;
            font-size: 12px;
        }
        .updates-table th {
            background: #e5874f;
            color: #000000;
            padding: 8px 10px;
            border: 1px solid #575757;
            text-align: left;
            position: sticky;
            top: 0;
        }
        .updates-table td {
            padding: 7px 10px;
            border: 1px solid #cbd5e1;
            color: #2e2f2f;
        }
        .updates-table tr:nth-child(even) {
            background: #fff8f0;
        }
        .view-pdf-btn {
            color: #b22f30;
            font-weight: 700;
        }
        .view-pdf-btn:hover {
            text-decoration: underline;
        }

        /* 7. Full-Bleed Multi-Column Footer */
        .foot-bg {
            background: linear-gradient(180deg, #ea7633 0%, #d3641d 100%);
            color: #000000;
            padding: 24px 0 16px 0;
            border-top: 4px solid #7b0406;
        }
        .footer-top-grid {
            display: grid;
            grid-template-columns: 72% 28%;
            gap: 20px;
            padding-bottom: 16px;
        }
        .footer-heading {
            color: #ffffff;
            font-size: 14px;
            font-weight: 700;
            margin: 0 0 10px 0;
            padding-bottom: 4px;
            border-bottom: 2px solid #ffffff;
            display: inline-block;
        }
        .footer-links-2col {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 6px 20px;
        }
        .footer-link {
            font-size: 12px;
            font-weight: 600;
            padding: 3px 5px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            border-radius: 3px;
        }
        .footer-link:hover {
            background: #da5602;
            color: #ffffff;
        }
        .footer-mid-row {
            border-top: 1px solid #f7cbaa;
            padding: 12px 0;
            display: flex;
            justify-content: space-between;
            font-size: 11.5px;
            font-weight: 600;
            flex-wrap: wrap;
            gap: 8px;
        }
        .footer-bottom-row {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 16px;
            padding-top: 6px;
        }
        .visitor-pill {
            background: #ffffff;
            color: #7b0406;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 11.5px;
            font-weight: 700;
            box-shadow: inset 0 1px 3px rgba(0,0,0,0.2);
        }

        /* Floating Feedback Tab & Scroll-To-Top */
        .floating-feedback {
            position: fixed;
            right: 0;
            top: 45%;
            background: #c74a02;
            color: #ffffff;
            padding: 12px 7px;
            border-radius: 10px 0 0 10px;
            font-size: 12px;
            font-weight: 700;
            writing-mode: vertical-rl;
            text-orientation: mixed;
            cursor: pointer;
            box-shadow: -2px 2px 8px rgba(0,0,0,0.25);
            z-index: 999;
        }
        .floating-feedback:hover {
            background: #7b0406;
        }
        .scroll-top-btn {
            position: fixed;
            right: 18px;
            bottom: 18px;
            width: 38px;
            height: 38px;
            border-radius: 50%;
            background: #7b0406;
            color: #ffffff;
            border: 2px solid #ffcf40;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            font-size: 18px;
            box-shadow: 0 3px 8px rgba(0,0,0,0.3);
            z-index: 999;
        }

        /* Responsive adjustments */
        @media (max-width: 900px) {
            .hero-grid { grid-template-columns: 1fr; }
            .grid-4 { grid-template-columns: repeat(2, 1fr); }
            .footer-top-grid { grid-template-columns: 1fr; }
            .head-tbl { flex-direction: column; gap: 10px; text-align: center; }
        }
        @media (max-width: 560px) {
            .grid-4 { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<!-- 1. Top Brand Header Banner -->
<header class="top-header-band">
    <div class="container-1002 head-tbl">
        <div class="header-emblem">
            <i class="bi bi-bank2"></i>
            <span>GOVT. PORTAL</span>
        </div>

        <div class="header-title-wrap">
            <div class="header-title-ta">தமிழ்நாடு மின்-சேவை மையம்</div>
            <h1 class="header-title-en">E-SEVAI CITIZEN SERVICES PORTAL</h1>
            <div class="header-subtitle">Integrated User Onboarding, Job Orders &amp; Master Configuration</div>
        </div>

        <div class="header-right-badge">
            <i class="bi bi-shield-check"></i>
            <div class="badge-txt">DIGITAL<br/>CITIZEN<br/>SERVICES</div>
        </div>
    </div>
</header>

<!-- 2. Primary Navigation Bar -->
<nav class="nav-band">
    <div class="container-1002">
        <ul class="nav-menu">
            <li><a href="${createLink(uri: '/')}" class="active-nav"><i class="bi bi-house-fill"></i> Home</a></li>
            <li><a href="#services-section">Citizen Services</a></li>
            <li><a href="#services-section">Certificates</a></li>
            <li><a href="#updates-section">Online Applications</a></li>
            <li><a href="#updates-section">Status Tracking</a></li>
            <li><a href="${createLink(controller: 'user', action: 'register')}">Shop Registration</a></li>
            <g:if test="${loggedInUser}">
                <li><a href="${createLink(controller: 'home', action: 'dashboard')}" class="nav-auth-highlight"><i class="bi bi-speedometer2"></i> Dashboard</a></li>
                <li><a href="${createLink(controller: 'auth', action: 'logout')}"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
            </g:if>
            <g:else>
                <li><a href="${createLink(controller: 'auth', action: 'login')}" class="nav-auth-highlight"><i class="bi bi-box-arrow-in-right"></i> Login</a></li>
                <li><a href="${createLink(controller: 'user', action: 'register')}"><i class="bi bi-person-plus"></i> Register</a></li>
            </g:else>
        </ul>
    </div>
</nav>

<!-- 3. Split Hero & Image Slider -->
<section class="hero-band">
    <div class="container-1002 hero-grid">
        <!-- Left Static Anchor -->
        <div class="hero-left-card">
            <div class="civic-icon">
                <i class="bi bi-building-check"></i>
            </div>
            <h2>E-Sevai Maiyam</h2>
            <p>One-stop digital gateway for citizen certificates, welfare schemes, land records, and authorized shop operations.</p>
            <g:if test="${loggedInUser}">
                <a href="${createLink(controller: 'home', action: 'dashboard')}" class="hero-cta-btn">Go to Dashboard &raquo;</a>
            </g:if>
            <g:else>
                <a href="${createLink(controller: 'auth', action: 'login')}" class="hero-cta-btn">Portal Login &raquo;</a>
            </g:else>
        </div>

        <!-- Right Interactive Carousel -->
        <div class="hero-slider" id="heroSlider">
            <div class="slide slide-1 active">
                <span class="slide-tag">Section 1 &bull; Shop Onboarding</span>
                <h3>Authorized E-Sevai Shop Registration</h3>
                <p>Register your E-Sevai Maiyam center online, verify via email OTP, and get instant Admin approval to start citizen services.</p>
                <a href="${createLink(controller: 'user', action: 'register')}" class="hero-cta-btn" style="width: fit-content;">Register Shop Now &raquo;</a>
            </div>
            <div class="slide slide-2">
                <span class="slide-tag">Section 2 &bull; Revenue Services</span>
                <h3>Instant Revenue &amp; Community Certificates</h3>
                <p>Apply for Income, Community, Nativity, and First Graduate certificates with real-time SLA tracking and digital signatures.</p>
                <a href="${createLink(controller: 'auth', action: 'login')}" class="hero-cta-btn" style="width: fit-content;">Start Work &raquo;</a>
            </div>
            <div class="slide slide-3">
                <span class="slide-tag">Section 3 &bull; Staff Delegation</span>
                <h3>Shop Owner &amp; Employee Access Control</h3>
                <p>Shop owners can onboard counter staff (Employees) to process job orders, record payments, and close citizen requests.</p>
                <a href="${createLink(controller: 'auth', action: 'login')}" class="hero-cta-btn" style="width: fit-content;">Operator Login &raquo;</a>
            </div>
            <div class="slide slide-4">
                <span class="slide-tag">Payments &amp; GST</span>
                <h3>Unified Payment &amp; Reconciliation</h3>
                <p>Transparent fee calculation with automated GST/Tax mapping, UPI/Cash/Bank receipt generation, and daily reports.</p>
                <a href="#updates-section" class="hero-cta-btn" style="width: fit-content;">View Circulars &raquo;</a>
            </div>
            <div class="slide slide-5">
                <span class="slide-tag">Security &amp; 2FA</span>
                <h3>OTP Verification &amp; Audit Compliance</h3>
                <p>Protected by PBKDF2 password hashing, 5-minute inactivity timeout, and complete login &amp; activity audit trails.</p>
                <a href="${createLink(controller: 'auth', action: 'login')}" class="hero-cta-btn" style="width: fit-content;">Secure Sign In &raquo;</a>
            </div>

            <button class="slider-arrow slider-prev" onclick="changeSlide(-1)" aria-label="Previous slide">&#10094;</button>
            <button class="slider-arrow slider-next" onclick="changeSlide(1)" aria-label="Next slide">&#10095;</button>

            <div class="slider-dots">
                <button class="slider-dot active" onclick="goToSlide(0)">1</button>
                <button class="slider-dot" onclick="goToSlide(1)">2</button>
                <button class="slider-dot" onclick="goToSlide(2)">3</button>
                <button class="slider-dot" onclick="goToSlide(3)">4</button>
                <button class="slider-dot" onclick="goToSlide(4)">5</button>
            </div>
        </div>
    </div>
</section>

<!-- 4. Flash News Marquee Ticker -->
<div class="ticker-band">
    <div class="container-1002 ticker-inner">
        <span class="flash-badge">Flash News</span>
        <marquee class="ticker-marquee" behavior="scroll" direction="left" scrollamount="5" onmouseover="this.stop();" onmouseout="this.start();">
            Welcome to E-Sevai Citizen Services Portal &nbsp;|&nbsp; New E-Sevai Shop Onboarding &amp; Subscription registrations are open! &nbsp;|&nbsp; Toll-Free Helpline: 1800-425-1333 (24x7 Support) &nbsp;|&nbsp; Please verify your OTP within 10 minutes during account activation.
        </marquee>
    </div>
</div>

<!-- 5. Main 4-Column Service & Info Grid -->
<main class="container-1002 main-content" id="services-section">

    <!-- Row 1: Quick-Action Banner Tiles -->
    <div class="grid-4">
        <div class="tile-stack">
            <a href="${createLink(controller: 'auth', action: 'login')}" class="promo-tile maroon-tile">
                <span><i class="bi bi-pencil-square"></i> Apply Online</span>
                <span>&raquo;</span>
            </a>
            <div class="promo-tile">
                <span><i class="bi bi-headset"></i> 24/7 Helpline: 1800-425-1333</span>
            </div>
        </div>

        <div class="tile-stack">
            <a href="${createLink(controller: 'auth', action: 'login')}" class="promo-tile">
                <span><i class="bi bi-search"></i> Track Application</span>
                <span>&raquo;</span>
            </a>
            <a href="${createLink(controller: 'auth', action: 'login')}" class="promo-tile-sub">
                <span>Verify Certificate</span>
                <span>&raquo;</span>
            </a>
        </div>

        <div class="tile-stack">
            <a href="${createLink(controller: 'user', action: 'register')}" class="promo-tile-sub">
                <span><i class="bi bi-shop"></i> Locate e-Sevai Centre</span>
                <span>&raquo;</span>
            </a>
            <a href="${createLink(controller: 'user', action: 'register')}" class="promo-tile-sub">
                <span><i class="bi bi-person-badge"></i> New Shop Onboarding</span>
                <span>&raquo;</span>
            </a>
            <a href="${createLink(controller: 'auth', action: 'login')}" class="promo-tile-sub">
                <span><i class="bi bi-key"></i> Operator / Staff Login</span>
                <span>&raquo;</span>
            </a>
        </div>

        <div class="tile-stack">
            <a href="${createLink(controller: 'auth', action: 'login')}" class="promo-tile maroon-tile">
                <span><i class="bi bi-shield-lock"></i> Admin Approval Desk</span>
                <span>&raquo;</span>
            </a>
            <a href="#updates-section" class="promo-tile">
                <span><i class="bi bi-file-earmark-pdf"></i> G.O.s &amp; Circulars</span>
                <span>&raquo;</span>
            </a>
        </div>
    </div>

    <!-- Row 2: Core Service Category Cards + Live Portal Updates -->
    <div class="grid-4">
        <div class="service-block">
            <div class="block-hd">Revenue Certificates</div>
            <div class="block-banner"><i class="bi bi-file-earmark-text"></i></div>
            <div class="block-body">
                <ul class="block-list">
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">Community Certificate</a></li>
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">Income Certificate</a></li>
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">Nativity Certificate</a></li>
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">First Graduate Certificate</a></li>
                </ul>
                <a href="${createLink(controller: 'auth', action: 'login')}" class="more-link">more...</a>
            </div>
        </div>

        <div class="service-block">
            <div class="block-hd">Welfare Schemes</div>
            <div class="block-banner"><i class="bi bi-people-fill"></i></div>
            <div class="block-body">
                <ul class="block-list">
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">Old Age Pension (OAP)</a></li>
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">Marriage Assistance</a></li>
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">Destitute Widow Pension</a></li>
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">Differently Abled Aid</a></li>
                </ul>
                <a href="${createLink(controller: 'auth', action: 'login')}" class="more-link">more...</a>
            </div>
        </div>

        <div class="service-block">
            <div class="block-hd">Utility &amp; Bill Payments</div>
            <div class="block-banner"><i class="bi bi-credit-card-2-front"></i></div>
            <div class="block-body">
                <ul class="block-list">
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">TNEB Electricity Bill</a></li>
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">Metro Water &amp; Property Tax</a></li>
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">Traffic E-Challan Payment</a></li>
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">FASTag &amp; Municipal Fees</a></li>
                </ul>
                <a href="${createLink(controller: 'auth', action: 'login')}" class="more-link">more...</a>
            </div>
        </div>

        <!-- Col 4: Live Portal Updates -->
        <div class="widget-box">
            <div class="widget-hd">E-Sevai Live Updates</div>
            <div class="widget-body">
                <div><strong>Portal Status:</strong> <span style="color: #16a34a; font-weight: 700;">&bull; Online</span></div>
                <div class="metric-highlight">12,450+</div>
                <div style="font-size: 11.5px; color: #585858; margin-bottom: 8px;">Active E-Sevai Maiyam Centers</div>
                <hr style="border: none; border-top: 1px dashed #d9b99b; margin: 8px 0;"/>
                <div style="font-size: 11.5px; color: #7b0406;">
                    <i class="bi bi-info-circle-fill"></i> <strong>Advisory:</strong> Shop owners must complete OTP verification before Admin approval.
                </div>
            </div>
        </div>
    </div>

    <!-- Row 3: Secondary Category Cards + Daily Schedule -->
    <div class="grid-4">
        <div class="service-block">
            <div class="block-hd">Land Records</div>
            <div class="block-banner"><i class="bi bi-map"></i></div>
            <div class="block-body">
                <ul class="block-list">
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">Patta / Chitta Extract</a></li>
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">FMB Sketch Download</a></li>
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">Patta Transfer Application</a></li>
                </ul>
                <a href="${createLink(controller: 'auth', action: 'login')}" class="more-link">more...</a>
            </div>
        </div>

        <div class="service-block">
            <div class="block-hd">Civil Supplies / Ration</div>
            <div class="block-banner"><i class="bi bi-card-checklist"></i></div>
            <div class="block-body">
                <ul class="block-list">
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">New Smart Ration Card</a></li>
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">Add / Remove Family Member</a></li>
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">Address Change Request</a></li>
                </ul>
                <a href="${createLink(controller: 'auth', action: 'login')}" class="more-link">more...</a>
            </div>
        </div>

        <div class="service-block">
            <div class="block-hd">Licenses &amp; Permits</div>
            <div class="block-banner"><i class="bi bi-award"></i></div>
            <div class="block-body">
                <ul class="block-list">
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">MSME / Udyam Registration</a></li>
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">FSSAI Food License</a></li>
                    <li><i class="bi bi-caret-right-fill"></i> <a href="${createLink(controller: 'auth', action: 'login')}">Trade &amp; Shop Act License</a></li>
                </ul>
                <a href="${createLink(controller: 'auth', action: 'login')}" class="more-link">more...</a>
            </div>
        </div>

        <!-- Col 4: Counter / Camp Schedule -->
        <div class="widget-box">
            <div class="widget-hd">Counter Schedules</div>
            <div class="widget-body">
                <div class="schedule-row">
                    <span class="schedule-time">09:30 AM</span>
                    <span>Center Opening &amp; Sync</span>
                </div>
                <div class="schedule-row">
                    <span class="schedule-time">10:00 AM</span>
                    <span>Certificate Filing</span>
                </div>
                <div class="schedule-row">
                    <span class="schedule-time">02:00 PM</span>
                    <span>Welfare &amp; Land Camp</span>
                </div>
                <div class="schedule-row">
                    <span class="schedule-time">05:30 PM</span>
                    <span>Payment Reconciliation</span>
                </div>
            </div>
        </div>
    </div>

    <!-- 6. Full-Width Tabbed Updates / Notifications / Tenders Table -->
    <section class="tabs-container" id="updates-section">
        <div class="tab-buttons">
            <button class="tab-btn active" onclick="switchTab('circulars', this)">Latest Circulars</button>
            <button class="tab-btn" onclick="switchTab('notifications', this)">Service Notifications</button>
            <button class="tab-btn" onclick="switchTab('tenders', this)">G.O.s &amp; Tenders</button>
        </div>

        <div id="tab-circulars" class="tab-panel active">
            <table class="updates-table">
                <thead>
                    <tr>
                        <th style="width: 60px;">S.No</th>
                        <th>Circular / Update Description</th>
                        <th style="width: 170px;">Date</th>
                        <th style="width: 100px;">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>1</td>
                        <td>Revised guidelines for E-Sevai Shop Owner onboarding &amp; OTP verification</td>
                        <td>02-12-2026</td>
                        <td><a href="${createLink(controller: 'user', action: 'register')}" class="view-pdf-btn">View</a></td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td>Mandatory 5-minute inactivity session timeout enabled for all operator accounts</td>
                        <td>28-11-2026</td>
                        <td><a href="${createLink(controller: 'auth', action: 'login')}" class="view-pdf-btn">View</a></td>
                    </tr>
                    <tr>
                        <td>3</td>
                        <td>Updated service charge &amp; GST mapping for Revenue Certificates</td>
                        <td>20-11-2026</td>
                        <td><a href="#services-section" class="view-pdf-btn">View</a></td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div id="tab-notifications" class="tab-panel">
            <table class="updates-table">
                <thead>
                    <tr>
                        <th style="width: 60px;">S.No</th>
                        <th>Notification Title</th>
                        <th style="width: 170px;">Published On</th>
                        <th style="width: 100px;">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>1</td>
                        <td>Special camp for First Graduate &amp; Income Certificates across all districts</td>
                        <td>01-12-2026</td>
                        <td><a href="${createLink(controller: 'auth', action: 'login')}" class="view-pdf-btn">Details</a></td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td>Scheduled maintenance window for payment gateway reconciliation</td>
                        <td>25-11-2026</td>
                        <td><a href="${createLink(controller: 'auth', action: 'login')}" class="view-pdf-btn">Details</a></td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div id="tab-tenders" class="tab-panel">
            <table class="updates-table">
                <thead>
                    <tr>
                        <th style="width: 60px;">S.No</th>
                        <th>G.O. / Tender Reference</th>
                        <th style="width: 170px;">Last Date &amp; Time</th>
                        <th style="width: 100px;">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>1</td>
                        <td>G.O. (Ms) No. 142 - Expansion of E-Sevai Maiyam Centers in Rural Taluks</td>
                        <td>15-12-2026 05:00 PM</td>
                        <td><a href="${createLink(controller: 'user', action: 'register')}" class="view-pdf-btn">Apply</a></td>
                    </tr>
                </tbody>
            </table>
        </div>
    </section>

</main>

<!-- 7. Full-Bleed Multi-Column Footer -->
<footer class="foot-bg">
    <div class="container-1002">
        <div class="footer-top-grid">
            <div>
                <h4 class="footer-heading">Citizen Services &amp; Portals :</h4>
                <div class="footer-links-2col">
                    <a href="${createLink(controller: 'auth', action: 'login')}" class="footer-link"><i class="bi bi-diamond-fill" style="font-size: 8px;"></i> Revenue Certificates</a>
                    <a href="${createLink(controller: 'auth', action: 'login')}" class="footer-link"><i class="bi bi-diamond-fill" style="font-size: 8px;"></i> Welfare Schemes</a>
                    <a href="${createLink(controller: 'auth', action: 'login')}" class="footer-link"><i class="bi bi-diamond-fill" style="font-size: 8px;"></i> Land Records (Patta/Chitta)</a>
                    <a href="${createLink(controller: 'auth', action: 'login')}" class="footer-link"><i class="bi bi-diamond-fill" style="font-size: 8px;"></i> Civil Supplies / Ration</a>
                    <a href="${createLink(controller: 'user', action: 'register')}" class="footer-link"><i class="bi bi-diamond-fill" style="font-size: 8px;"></i> E-Sevai Shop Onboarding</a>
                    <a href="${createLink(controller: 'auth', action: 'login')}" class="footer-link"><i class="bi bi-diamond-fill" style="font-size: 8px;"></i> Operator / Employee Login</a>
                </div>
            </div>

            <div>
                <h4 class="footer-heading">Information :</h4>
                <div style="display: flex; flex-direction: column; gap: 4px;">
                    <a href="${createLink(uri: '/')}" class="footer-link"><i class="bi bi-diamond-fill" style="font-size: 8px;"></i> Home</a>
                    <a href="${createLink(controller: 'home', action: 'about')}" class="footer-link"><i class="bi bi-diamond-fill" style="font-size: 8px;"></i> About E-Sevai</a>
                    <a href="${createLink(controller: 'home', action: 'contact')}" class="footer-link"><i class="bi bi-diamond-fill" style="font-size: 8px;"></i> Contact &amp; Helpline</a>
                    <a href="${createLink(controller: 'auth', action: 'forgotPassword')}" class="footer-link"><i class="bi bi-diamond-fill" style="font-size: 8px;"></i> Forgot Password</a>
                </div>
            </div>
        </div>

        <div class="footer-mid-row">
            <span>&copy; ${new java.text.SimpleDateFormat('yyyy').format(new Date())} E-Sevai Citizen Services Portal. All Rights Reserved.</span>
            <span>Best viewed in Chrome, Edge &amp; Firefox (1024x768 and above)</span>
        </div>

        <div class="footer-bottom-row">
            <span class="visitor-pill">Total Visitors : 1,248,930</span>
            <span class="visitor-pill">Today's Visitors : 3,412</span>
        </div>
    </div>
</footer>

<!-- Floating Feedback Tab & Scroll-To-Top -->
<a href="${createLink(controller: 'home', action: 'contact')}" class="floating-feedback">Feedback</a>
<button class="scroll-top-btn" onclick="window.scrollTo({top: 0, behavior: 'smooth'});" title="Back to Top">
    <i class="bi bi-arrow-up"></i>
</button>

<script>
    var currentSlide = 0;
    var slides = document.querySelectorAll('#heroSlider .slide');
    var dots = document.querySelectorAll('#heroSlider .slider-dot');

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
        var panels = document.querySelectorAll('.tab-panel');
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
