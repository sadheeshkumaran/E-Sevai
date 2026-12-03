<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Login | E-Sevai Portal</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"/>
    <style>
        :root {
            --navy-900: #0f172a;
            --blue-600: #2563eb;
            --blue-700: #1d4ed8;
            --teal-600: #0d9488;
            --slate-50: #f8fafc;
            --slate-200: #e2e8f0;
            --slate-600: #475569;
        }
        * { box-sizing: border-box; }
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', system-ui, -apple-system, Roboto, Arial, sans-serif;
            background: linear-gradient(135deg, #0f172a 0%, #1e3a8a 55%, #0f766e 100%);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 20px;
            color: var(--navy-900);
        }
        .login-card {
            background: #ffffff;
            width: 100%;
            max-width: 440px;
            border-radius: 16px;
            padding: 36px 32px;
            box-shadow: 0 20px 45px rgba(15, 23, 42, 0.35);
        }
        .top-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 22px;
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
        .brand-header {
            text-align: center;
            margin-bottom: 24px;
        }
        .brand-badge {
            width: 54px;
            height: 54px;
            border-radius: 14px;
            background: linear-gradient(135deg, var(--blue-600), var(--teal-600));
            color: #ffffff;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 26px;
            margin-bottom: 12px;
            box-shadow: 0 6px 16px rgba(37, 99, 235, 0.28);
        }
        .brand-header h1 {
            margin: 0 0 4px 0;
            font-size: 22px;
            font-weight: 800;
            color: var(--navy-900);
        }
        .brand-header p {
            margin: 0;
            font-size: 13.5px;
            color: var(--slate-600);
        }
        .alert-box {
            padding: 11px 14px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 16px;
        }
        .alert-error {
            background: #fef2f2;
            color: #b91c1c;
            border: 1px solid #fecaca;
        }
        .alert-success {
            background: #f0fdf4;
            color: #15803d;
            border: 1px solid #bbf7d0;
        }
        .form-group {
            margin-bottom: 16px;
        }
        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 6px;
            color: #334155;
        }
        .input-wrap {
            position: relative;
        }
        .input-wrap i.prefix {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 16px;
        }
        .input-wrap i.toggle-pass {
            position: absolute;
            right: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 16px;
            cursor: pointer;
        }
        .input-wrap input {
            width: 100%;
            height: 46px;
            padding: 10px 40px 10px 42px;
            border: 1.5px solid var(--slate-200);
            border-radius: 10px;
            font-size: 14px;
            color: var(--navy-900);
            outline: none;
            transition: border-color 0.2s;
        }
        .input-wrap input:focus {
            border-color: var(--blue-600);
        }
        .options-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 13px;
            margin-bottom: 20px;
            color: var(--slate-600);
        }
        .options-row a {
            color: var(--blue-600);
            text-decoration: none;
            font-weight: 600;
        }
        .btn-submit {
            width: 100%;
            height: 48px;
            background: var(--blue-600);
            color: #ffffff;
            border: none;
            border-radius: 10px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
        }
        .btn-submit:hover {
            background: var(--blue-700);
        }
        .bottom-link {
            text-align: center;
            margin-top: 20px;
            font-size: 13.5px;
            color: var(--slate-600);
        }
        .bottom-link a {
            color: var(--teal-600);
            text-decoration: none;
            font-weight: 700;
        }
    </style>
</head>
<body>

<div class="login-card">
    <div class="top-row">
        <a href="${createLink(uri: '/')}" class="back-link">
            <i class="bi bi-arrow-left"></i> Back to Home
        </a>
        <span style="font-size: 11.5px; font-weight: 700; color: #0d9488; background: #f0fdfa; padding: 4px 10px; border-radius: 999px;">E-Sevai Portal</span>
    </div>

    <div class="brand-header">
        <div class="brand-badge"><i class="bi bi-globe2"></i></div>
        <h1>Welcome Back</h1>
        <p>Sign in to your E-Sevai Portal account</p>
    </div>

    <g:if test="${flash.error}">
        <div class="alert-box alert-error">${flash.error}</div>
    </g:if>
    <g:if test="${flash.message}">
        <div class="alert-box alert-success">${flash.message}</div>
    </g:if>

    <g:form controller="auth" action="authenticate" method="POST">
        <g:if test="${params.timeout == 'inactivity'}">
            <input type="hidden" name="fromInactivity" value="true"/>
            <input type="hidden" name="timeoutUid" value="${params.uid ?: ''}"/>
        </g:if>

        <div class="form-group">
            <label>Username or Email</label>
            <div class="input-wrap">
                <i class="bi bi-person prefix"></i>
                <input type="text" name="identifier" value="${params.user ?: ''}" placeholder="Enter username or email" required autofocus autocomplete="username"/>
            </div>
        </div>

        <div class="form-group">
            <label>Password</label>
            <div class="input-wrap">
                <i class="bi bi-lock prefix"></i>
                <input type="password" id="loginPasswordField" name="password" placeholder="Enter password" required autocomplete="current-password"/>
                <i class="bi bi-eye toggle-pass" id="loginToggleBtn" onclick="togglePassword('loginPasswordField', 'loginToggleBtn')"></i>
            </div>
        </div>

        <div class="options-row">
            <label style="display: flex; align-items: center; gap: 6px; cursor: pointer;">
                <input type="checkbox" name="rememberMe" value="true"/> Remember me
            </label>
            <g:link controller="auth" action="forgotPassword">Forgot Password?</g:link>
        </div>

        <button type="submit" class="btn-submit">
            Login &nbsp;<i class="bi bi-arrow-right"></i>
        </button>

        <div class="bottom-link">
            New E-Sevai Shop? <g:link controller="user" action="register">Register Shop</g:link>
        </div>
    </g:form>
</div>

<script>
function togglePassword(inputId, iconId) {
    var field = document.getElementById(inputId);
    var icon = document.getElementById(iconId);
    if (field.type === 'password') {
        field.type = 'text';
        icon.classList.remove('bi-eye');
        icon.classList.add('bi-eye-slash');
    } else {
        field.type = 'password';
        icon.classList.remove('bi-eye-slash');
        icon.classList.add('bi-eye');
    }
}
</script>

</body>
</html>
