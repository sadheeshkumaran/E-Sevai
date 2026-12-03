<!doctype html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Dashboard | E-Sevai Portal</title>
    <style>
        .dashboard-container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }
        .dash-hero {
            background: linear-gradient(135deg, #0c1e38 0%, #172554 100%);
            border: 1px solid #1e3a8a;
            border-radius: 16px;
            padding: 32px;
            color: #ffffff;
            margin-bottom: 24px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .dash-hero h1 {
            margin: 0 0 8px 0;
            font-size: 26px;
            font-weight: 700;
        }
        .dash-hero p {
            margin: 0;
            color: #93c5fd;
            font-size: 14.5px;
        }
        .role-pill {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 6px 14px;
            background: rgba(37, 99, 235, 0.25);
            border: 1px solid #3b82f6;
            border-radius: 999px;
            color: #bfdbfe;
            font-size: 13px;
            font-weight: 600;
        }
        .cards-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
            margin-bottom: 28px;
        }
        .feature-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 24px;
            box-shadow: 0 4px 12px rgba(15, 23, 42, 0.04);
            transition: transform 0.2s, box-shadow 0.2s;
        }
        html[data-theme="dark"] .feature-card {
            background: #0c1e38;
            border-color: #1e3a8a;
            color: #f1f5f9;
        }
        .feature-card .icon-box {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            margin-bottom: 16px;
        }
        .feature-card h3 {
            margin: 0 0 6px 0;
            font-size: 17px;
            font-weight: 700;
        }
        .feature-card p {
            margin: 0 0 16px 0;
            font-size: 13.5px;
            color: #64748b;
            line-height: 1.5;
        }
        html[data-theme="dark"] .feature-card p {
            color: #94a3b8;
        }
        .info-table-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 24px;
        }
        html[data-theme="dark"] .info-table-card {
            background: #0c1e38;
            border-color: #1e3a8a;
            color: #f1f5f9;
        }
        .info-row {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #f1f5f9;
            font-size: 14px;
        }
        html[data-theme="dark"] .info-row {
            border-color: #162d54;
        }
        .info-row:last-child {
            border-bottom: none;
        }
        .info-label {
            color: #64748b;
            font-weight: 500;
        }
        html[data-theme="dark"] .info-label {
            color: #94a3b8;
        }
        .info-value {
            font-weight: 600;
            color: #0f172a;
        }
        html[data-theme="dark"] .info-value {
            color: #f8fafc;
        }
        .status-badge-active {
            background: #ecfdf5;
            color: #059669;
            padding: 3px 10px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 600;
            border: 1px solid #a7f3d0;
        }
    </style>
</head>
<body>

<div class="dashboard-container">
    <div class="dash-hero">
        <div>
            <h1>Welcome, ${user.fullName ?: user.username}</h1>
            <p>E-Sevai Portal &bull; Integrated Citizen Services, Job Orders & Master Configuration</p>
        </div>
        <div>
            <span class="role-pill">
                <i class="bi bi-shield-check"></i> ${roleTitle}
            </span>
        </div>
    </div>

    <div class="cards-grid">
        <div class="feature-card">
            <div class="icon-box" style="background: #eff6ff; color: #2563eb;">
                <i class="bi bi-person-check"></i>
            </div>
            <h3>Authentication & Onboarding</h3>
            <p>Self-service registration with email OTP verification, password setup, and 5-min inactivity security.</p>
            <span class="status-badge-active">Online &bull; 2FA Ready</span>
        </div>

        <div class="feature-card">
            <div class="icon-box" style="background: #f0fdf4; color: #16a34a;">
                <i class="bi bi-shop"></i>
            </div>
            <h3>E-Sevai Center Details</h3>
            <p>${shop ? shop.shopName : 'System Administration Console'}</p>
            <span class="status-badge-active">${shop ? ('Code: ' + shop.shopCode) : 'Super Admin Mode'}</span>
        </div>

        <div class="feature-card">
            <div class="icon-box" style="background: #faf5ff; color: #9333ea;">
                <i class="bi bi-briefcase"></i>
            </div>
            <h3>Job Orders & Processing</h3>
            <p>Citizen service requests, payment recording, tracking, and job closure flow.</p>
            <span style="font-size: 12px; color: #9333ea; font-weight: 600;">Phase 2 Ready</span>
        </div>
    </div>

    <div class="info-table-card">
        <h3 style="margin-top: 0; margin-bottom: 16px; font-size: 18px; font-weight: 700;">Active Account Overview</h3>
        <div class="info-row">
            <span class="info-label">Full Name</span>
            <span class="info-value">${user.fullName ?: 'Not Specified'}</span>
        </div>
        <div class="info-row">
            <span class="info-label">Username / Identifier</span>
            <span class="info-value">${user.username}</span>
        </div>
        <div class="info-row">
            <span class="info-label">Portal Role</span>
            <span class="info-value">
                <g:if test="${user.isAdmin()}">System Administrator (ADMIN)</g:if>
                <g:elseif test="${user.isShopOwner()}">E-Sevai Shop Owner (USER)</g:elseif>
                <g:else>Shop Staff / Employee (CUSTOMER)</g:else>
            </span>
        </div>
        <g:if test="${shop}">
            <div class="info-row">
                <span class="info-label">Assigned E-Sevai Shop</span>
                <span class="info-value">${shop.shopName} (${shop.district ?: 'Tamil Nadu'})</span>
            </div>
            <div class="info-row">
                <span class="info-label">Shop Approval Status</span>
                <span class="info-value" style="color: #16a34a;">&check; ${shop.approvalStatus}</span>
            </div>
        </g:if>
        <div class="info-row">
            <span class="info-label">Account Status</span>
            <span class="info-value" style="color: #16a34a;">&check; ${user.status}</span>
        </div>
        <div class="info-row">
            <span class="info-label">Security Protocol</span>
            <span class="info-value">PBKDF2-HMAC-SHA256 &bull; 5-Min Inactivity Timeout Guard</span>
        </div>
    </div>
</div>

</body>
</html>
