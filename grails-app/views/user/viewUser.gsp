<!doctype html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>User Details | E-Sevai Portal</title>
</head>
<body>
<div class="split-page-wrap" style="padding: 16px 20px 40px;">
    <!-- Top Back Navigation -->
    <div style="max-width: 800px; width: 100%; margin: 0 auto 10px;">
        <a href="${createLink(uri: '/dashboard')}" class="subpage-back-btn">
            <i class="bi bi-arrow-left"></i> Back to Dashboard
        </a>
    </div>

    <div style="max-width: 800px; width: 100%; margin: 0 auto; background: #0c1e38; padding: 36px; border-radius: 14px; box-shadow: 0 8px 32px rgba(0,0,0,0.35); border: 1px solid #16325c;">
        <h2 style="font-size: 22px; font-weight: 700; color: #ffffff; margin: 0 0 18px;">User Details</h2>

        <table style="width: 100%; border-collapse: collapse; font-size: 14px;">
            <tr style="border-bottom: 1px solid #16325c;"><td style="padding: 11px 0; font-weight: 600; width: 35%; color: #94a3b8;">User ID</td><td style="color: #ffffff;">${user.id}</td></tr>
            <tr style="border-bottom: 1px solid #16325c;"><td style="padding: 11px 0; font-weight: 600; color: #94a3b8;">Username</td><td style="font-weight: 600; color: #ffffff;">${user.username}</td></tr>
            <tr style="border-bottom: 1px solid #16325c;"><td style="padding: 11px 0; font-weight: 600; color: #94a3b8;">Full Name</td><td style="color: #ffffff;">${user.fullName}</td></tr>
            <tr style="border-bottom: 1px solid #16325c;"><td style="padding: 11px 0; font-weight: 600; color: #94a3b8;">Email</td><td style="color: #ffffff;">${user.email ?: '-'}</td></tr>
            <tr style="border-bottom: 1px solid #16325c;"><td style="padding: 11px 0; font-weight: 600; color: #94a3b8;">Mobile</td><td style="color: #ffffff;">${user.mobile ?: '-'}</td></tr>
            <tr style="border-bottom: 1px solid #16325c;"><td style="padding: 11px 0; font-weight: 600; color: #94a3b8;">Status</td><td><span style="background: ${user.status == 'ACTIVE' ? 'rgba(16, 185, 129, 0.15)' : 'rgba(239, 68, 68, 0.15)'}; color: ${user.status == 'ACTIVE' ? '#34d399' : '#f87171'}; border: 1px solid ${user.status == 'ACTIVE' ? 'rgba(16, 185, 129, 0.35)' : 'rgba(239, 68, 68, 0.35)'}; padding: 3px 9px; border-radius: 12px; font-weight: 700; font-size: 12px;">${user.status}</span></td></tr>
            <tr style="border-bottom: 1px solid #16325c;"><td style="padding: 11px 0; font-weight: 600; color: #94a3b8;">Company / Lender</td><td style="color: #ffffff;">${user.company?.companyName ?: '-'}</td></tr>
            <tr style="border-bottom: 1px solid #16325c;">
                <td style="padding: 11px 0; font-weight: 600; color: #94a3b8;">Roles</td>
                <td style="color: #ffffff;">
                    <g:each in="${user.roles}" var="role" status="i">
                        <g:if test="${i > 0}">, </g:if>
                        ${role.name}
                    </g:each>
                </td>
            </tr>
            <tr style="border-bottom: 1px solid #16325c;"><td style="padding: 11px 0; font-weight: 600; color: #94a3b8;">Created Date</td><td style="color: #94a3b8;">${user.dateCreated}</td></tr>
        </table>

        <div style="margin-top: 26px; display: flex; gap: 12px; justify-content: flex-end;">
            <g:link action="index" class="btn-form-reset" style="padding: 10px 18px;">Back to Users</g:link>
            <g:link action="editUser" id="${user.id}" class="btn-nav-primary" style="padding: 10px 18px;">Edit User</g:link>
        </div>
    </div>
</div>
</body>
</html>

