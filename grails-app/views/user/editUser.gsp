<!doctype html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Edit User | E-Sevai Portal</title>
</head>
<body>
<div class="split-page-wrap" style="padding: 16px 20px 40px;">
    <!-- Top Back Navigation -->
    <div style="max-width: 650px; width: 100%; margin: 0 auto 10px;">
        <a href="${createLink(uri: '/dashboard')}" class="subpage-back-btn">
            <i class="bi bi-arrow-left"></i> Back to Dashboard
        </a>
    </div>

    <div style="max-width: 650px; width: 100%; margin: 0 auto; background: #0c1e38; padding: 36px; border-radius: 14px; box-shadow: 0 8px 32px rgba(0,0,0,0.35); border: 1px solid #16325c;">
        <h2 style="font-size: 22px; font-weight: 700; color: #ffffff; margin: 0 0 18px;">Edit User</h2>

        <g:form controller="user" action="update" method="POST">
            <g:hiddenField name="id" value="${user.id}"/>

            <label class="field-label" style="color: #cbd5e1;">Username *</label>
            <div class="custom-input-group no-left-icon">
                <input type="text" name="username" required maxlength="100" value="${user.username}"/>
            </div>

            <label class="field-label" style="color: #cbd5e1;">Full Name *</label>
            <div class="custom-input-group no-left-icon">
                <input type="text" name="fullName" required maxlength="150" value="${user.fullName}"/>
            </div>

            <label class="field-label" style="color: #cbd5e1;">Email</label>
            <div class="custom-input-group no-left-icon">
                <input type="email" name="email" maxlength="150" value="${user.email ?: ''}"/>
            </div>

            <label class="field-label" style="color: #cbd5e1;">Mobile</label>
            <div class="custom-input-group no-left-icon">
                <input type="text" name="mobile" maxlength="20" value="${user.mobile ?: ''}"/>
            </div>

            <label class="field-label" style="color: #cbd5e1;">New Password (leave blank to keep current)</label>
            <div class="custom-input-group no-left-icon">
                <input type="password" name="password" minlength="8" autocomplete="new-password"/>
            </div>

            <div style="margin-top: 24px; display: flex; gap: 12px; justify-content: flex-end;">
                <g:link action="index" class="btn-form-reset" style="padding: 10px 18px;">Cancel</g:link>
                <button type="submit" class="btn-nav-primary" style="padding: 10px 20px;">Update User</button>
            </div>
        </g:form>
    </div>
</div>
</body>
</html>

