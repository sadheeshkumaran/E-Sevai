<!doctype html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>User Management | E-Sevai Portal</title>
</head>
<body>
<div class="split-page-wrap" style="padding: 16px 20px 40px;">
    <!-- Top Back Navigation -->
    <div style="max-width: 1100px; width: 100%; margin: 0 auto 10px;">
        <a href="${createLink(uri: '/dashboard')}" class="subpage-back-btn">
            <i class="bi bi-arrow-left"></i> Back to Dashboard
        </a>
    </div>

    <div style="max-width: 1100px; width: 100%; margin: 0 auto; background: #0c1e38; padding: 32px; border-radius: 14px; box-shadow: 0 8px 32px rgba(0,0,0,0.35); border: 1px solid #16325c;">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px; flex-wrap: wrap; gap: 14px;">
            <div>
                <h1 style="font-size: 24px; font-weight: 700; color: #ffffff; margin: 0 0 4px;">User Management</h1>
                <p style="color: #94a3b8; font-size: 14px; margin: 0;">Manage registered system users and account status.</p>
            </div>
            <g:link action="registerUser" class="btn-nav-primary" style="padding: 10px 18px;">
                <i class="bi bi-person-plus-fill"></i> + Create User
            </g:link>
        </div>

        <p style="font-size: 14px; color: #cbd5e1;">Total users: <strong>${total}</strong></p>

        <div style="overflow-x: auto;">
            <table style="width: 100%; border-collapse: collapse; font-size: 14px;">
                <thead>
                <tr style="background: #091a33; border-bottom: 2px solid #16325c; text-align: left; color: #94a3b8;">
                    <th style="padding: 12px 14px;">ID</th>
                    <th style="padding: 12px 14px;">Username</th>
                    <th style="padding: 12px 14px;">Full Name</th>
                    <th style="padding: 12px 14px;">Email</th>
                    <th style="padding: 12px 14px;">Mobile</th>
                    <th style="padding: 12px 14px;">Status</th>
                    <th style="padding: 12px 14px;">Actions</th>
                </tr>
                </thead>
                <tbody>
                <g:each in="${users}" var="u">
                    <tr style="border-bottom: 1px solid #16325c; color: #cbd5e1;">
                        <td style="padding: 12px 14px;">${u.id}</td>
                        <td style="padding: 12px 14px; font-weight: 600; color: #ffffff;"><g:encodeAs codec="HTML">${u.username}</g:encodeAs></td>
                        <td style="padding: 12px 14px;"><g:encodeAs codec="HTML">${u.fullName}</g:encodeAs></td>
                        <td style="padding: 12px 14px;"><g:encodeAs codec="HTML">${u.email ?: '-'}</g:encodeAs></td>
                        <td style="padding: 12px 14px;"><g:encodeAs codec="HTML">${u.mobile ?: '-'}</g:encodeAs></td>
                        <td style="padding: 12px 14px;">
                            <span style="display: inline-block; padding: 3px 9px; border-radius: 12px; font-size: 12px; font-weight: 700;
                                  background: ${u.status == 'ACTIVE' ? 'rgba(16, 185, 129, 0.15)' : 'rgba(239, 68, 68, 0.15)'};
                                  color: ${u.status == 'ACTIVE' ? '#34d399' : '#f87171'};
                                  border: 1px solid ${u.status == 'ACTIVE' ? 'rgba(16, 185, 129, 0.35)' : 'rgba(239, 68, 68, 0.35)'};">
                                ${u.status}
                            </span>
                        </td>
                        <td style="padding: 12px 14px;">
                            <g:link action="viewUser" id="${u.id}" class="btn-form-reset" style="padding: 6px 12px; font-size: 13px; margin-right: 4px;">View</g:link>
                            <g:link action="editUser" id="${u.id}" class="btn-form-reset" style="padding: 6px 12px; font-size: 13px; margin-right: 4px;">Edit</g:link>

                            <g:form action="changeStatus" method="POST" style="display: inline;">
                                <g:hiddenField name="id" value="${u.id}"/>
                                <g:if test="${u.status == 'ACTIVE'}">
                                    <g:hiddenField name="status" value="DISABLED"/>
                                    <button class="btn-form-reset" style="padding: 6px 12px; font-size: 13px; color: #b91c1c; border-color: #fca5a5;" type="submit">Disable</button>
                                </g:if>
                                <g:else>
                                    <g:hiddenField name="status" value="ACTIVE"/>
                                    <button class="btn-form-reset" style="padding: 6px 12px; font-size: 13px; color: #15803d; border-color: #86efac;" type="submit">Activate</button>
                                </g:else>
                            </g:form>
                        </td>
                    </tr>
                </g:each>

                <g:if test="${!users}">
                    <tr><td colspan="7" style="padding: 24px; text-align: center; color: #94a3b8;">No users found.</td></tr>
                </g:if>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>

