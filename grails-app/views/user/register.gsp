<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Register E-Sevai Shop | E-Sevai Portal</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"/>
    <style>
        :root {
            --navy-900: #0f172a;
            --blue-600: #2563eb;
            --blue-700: #1d4ed8;
            --teal-600: #0d9488;
            --slate-200: #e2e8f0;
            --slate-600: #475569;
        }
        * { box-sizing: border-box; }
        body {
            margin: 0;
            padding: 24px 16px;
            font-family: 'Segoe UI', system-ui, -apple-system, Roboto, Arial, sans-serif;
            background: linear-gradient(135deg, #0f172a 0%, #1e3a8a 55%, #0f766e 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--navy-900);
        }
        .reg-card-wrap {
            max-width: 960px;
            width: 100%;
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 20px 45px rgba(15, 23, 42, 0.35);
            display: flex;
            overflow: hidden;
        }
        .reg-sidebar {
            width: 38%;
            background: linear-gradient(160deg, #0f172a 0%, #1e3a8a 100%);
            color: #ffffff;
            padding: 36px 30px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .reg-sidebar h3 {
            margin: 0 0 10px 0;
            font-size: 22px;
            font-weight: 800;
        }
        .reg-sidebar p {
            color: #cbd5e1;
            font-size: 13.5px;
            line-height: 1.6;
            margin: 0 0 20px 0;
        }
        .reg-feature {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            margin-top: 18px;
        }
        .reg-feature i {
            font-size: 18px;
            color: #5eead4;
            background: rgba(20, 184, 166, 0.16);
            padding: 8px;
            border-radius: 8px;
        }
        .reg-feature h5 {
            margin: 0 0 3px 0;
            font-size: 14px;
            font-weight: 700;
        }
        .reg-feature span {
            color: #94a3b8;
            font-size: 12.5px;
            display: block;
        }
        .reg-main {
            width: 62%;
            padding: 36px 36px;
            background: #ffffff;
        }
        .top-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 16px;
        }
        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 13px;
            font-weight: 600;
            color: var(--slate-600);
            text-decoration: none;
        }
        .back-link:hover { color: var(--blue-600); }
        .reg-title {
            font-size: 22px;
            font-weight: 800;
            margin: 0 0 4px 0;
        }
        .reg-subtitle {
            font-size: 13.5px;
            color: var(--slate-600);
            margin: 0 0 22px 0;
        }
        .input-grid-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
        }
        .input-box {
            margin-bottom: 14px;
        }
        .input-box label {
            display: block;
            font-size: 12.5px;
            font-weight: 600;
            margin-bottom: 5px;
            color: #334155;
        }
        .input-box input {
            width: 100%;
            height: 42px;
            padding: 8px 12px;
            border: 1.5px solid var(--slate-200);
            border-radius: 8px;
            font-size: 13.5px;
            outline: none;
        }
        .input-box input:focus {
            border-color: var(--blue-600);
        }
        .btn-register-submit {
            width: 100%;
            height: 46px;
            background: var(--blue-600);
            color: #ffffff;
            border: none;
            border-radius: 10px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 6px;
        }
        .btn-register-submit:hover { background: var(--blue-700); }
        .card-bottom-link {
            text-align: center;
            margin-top: 16px;
            font-size: 13.5px;
            color: var(--slate-600);
        }
        .card-bottom-link a {
            color: var(--teal-600);
            text-decoration: none;
            font-weight: 700;
        }
        @media (max-width: 780px) {
            .reg-card-wrap { flex-direction: column; }
            .reg-sidebar, .reg-main { width: 100%; }
            .input-grid-2 { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<div class="reg-card-wrap">
    <div class="reg-sidebar">
        <div>
            <h3>Join E-Sevai Portal</h3>
            <p>Empowering citizen services with an integrated workflow for shop onboarding, job orders, and master configuration.</p>

            <div class="reg-feature">
                <i class="bi bi-shield-check"></i>
                <div>
                    <h5>Verified Citizen Network</h5>
                    <span>Official accreditation with Admin approval.</span>
                </div>
            </div>

            <div class="reg-feature">
                <i class="bi bi-briefcase"></i>
                <div>
                    <h5>Instant Job Orders</h5>
                    <span>Process citizen applications with payment tracking.</span>
                </div>
            </div>

            <div class="reg-feature">
                <i class="bi bi-people"></i>
                <div>
                    <h5>Employee Delegation</h5>
                    <span>Delegate operational tasks to shop staff securely.</span>
                </div>
            </div>
        </div>

        <div style="font-size: 12px; color: #94a3b8; margin-top: 24px;">
            &copy; ${new java.text.SimpleDateFormat('yyyy').format(new Date())} E-Sevai Integrated Portal
        </div>
    </div>

    <div class="reg-main">
        <div class="top-row">
            <a href="${createLink(uri: '/')}" class="back-link">
                <i class="bi bi-arrow-left"></i> Back to Home
            </a>
            <span style="font-size: 11.5px; font-weight: 700; color: #0d9488; background: #f0fdfa; padding: 4px 10px; border-radius: 999px;">Shop Onboarding</span>
        </div>

        <h2 class="reg-title">Register E-Sevai Shop</h2>
        <p class="reg-subtitle">Enter your center &amp; owner details to submit for Admin approval</p>

        <g:if test="${flash.error}">
            <div style="background: #fef2f2; color: #b91c1c; border: 1px solid #fecaca; padding: 11px; border-radius: 8px; margin-bottom: 14px; font-size: 13px;">
                ${flash.error}
            </div>
        </g:if>

        <g:form controller="user" action="saveRegistration" method="POST">
            <div class="input-grid-2">
                <div class="input-box">
                    <label>E-Sevai Shop Name *</label>
                    <input type="text" name="shopName" placeholder="e.g. Guindy E-Sevai Maiyam" required autofocus />
                </div>
                <div class="input-box">
                    <label>License / Registration No.</label>
                    <input type="text" name="licenseNumber" placeholder="e.g. TN-ESEVAI-9021" />
                </div>
            </div>

            <div class="input-grid-2">
                <div class="input-box">
                    <label>Owner Full Name *</label>
                    <input type="text" name="fullName" placeholder="e.g. K. Senthil Nathan" required />
                </div>
                <div class="input-box">
                    <label>Mobile Number *</label>
                    <input type="tel" name="mobile" placeholder="10-digit mobile" required />
                </div>
            </div>

            <div class="input-box">
                <label>Official Email Address *</label>
                <input type="email" name="email" placeholder="owner@example.com" required />
            </div>

            <div class="input-grid-2">
                <div class="input-box">
                    <label>Password (Min 8 chars) *</label>
                    <input type="password" name="password" placeholder="Create strong password" required />
                </div>
                <div class="input-box">
                    <label>District *</label>
                    <input type="text" name="district" placeholder="e.g. Chennai" required />
                </div>
            </div>

            <div class="input-box">
                <label>Shop Address</label>
                <input type="text" name="address" placeholder="Door No, Street, Landmark" />
            </div>

            <button type="submit" class="btn-register-submit">
                Submit for Admin Approval &nbsp;<i class="bi bi-arrow-right"></i>
            </button>

            <div class="card-bottom-link">
                Already registered? <g:link controller="auth" action="login">Login here</g:link>
            </div>
        </g:form>
    </div>
</div>

</body>
</html>
