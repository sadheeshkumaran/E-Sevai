<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>User Management â€¢ E-Sevai Portal</title>
    <style>
        html body .app-main-canvas {
            overflow-y: hidden !important;
            overflow-x: hidden !important;
        }

        .permission-page-wrapper {
            width: 100%;
            max-width: 1680px;
            height: 100% !important;
            max-height: 100% !important;
            margin: 0 auto;
            padding: 6px 16px 8px;
            box-sizing: border-box;
            display: flex;
            flex-direction: column;
            gap: 6px;
            overflow: hidden;
        }

        .permission-header-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-shrink: 0;
            gap: 12px;
        }

        .stats-pills {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .stat-pill {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            padding: 4px 10px;
            border-radius: 999px;
            font-size: 11px;
            font-weight: 600;
            border: 1px solid transparent;
        }

        .stat-pill.standard {
            background-color: rgba(16, 185, 129, 0.15);
            color: #34d399;
            border-color: rgba(16, 185, 129, 0.35);
        }

        .stat-pill.sensitive {
            background-color: rgba(239, 68, 68, 0.15);
            color: #f87171;
            border-color: rgba(239, 68, 68, 0.35);
        }

        .stat-pill.total {
            background-color: rgba(255, 255, 255, 0.06);
            color: #cbd5e1;
            border-color: #16325c;
        }

        /* User Selector Card */
        .user-selector-card {
            background: #0c1e38;
            border: 1px solid #16325c;
            border-radius: 10px;
            padding: 8px 14px;
            box-shadow: 0 4px 14px rgba(0,0,0,0.25);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            flex-shrink: 0;
        }

        .user-selector-left {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .user-avatar-circle {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            background: linear-gradient(135deg, #0f2942 0%, #1e40af 100%);
            color: #ffffff;
            font-size: 15px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 2px 4px rgba(15, 41, 66, 0.2);
            text-transform: uppercase;
        }

        .user-select-field {
            min-width: 240px;
        }

        .user-select-field label {
            display: block;
            font-size: 10.5px;
            font-weight: 700;
            color: #94a3b8;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 2px;
        }

        .custom-select {
            width: 100%;
            padding: 5px 10px;
            font-size: 12px;
            font-weight: 600;
            color: #ffffff;
            background-color: #091a33;
            border: 1.5px solid #16325c;
            border-radius: 6px;
            outline: none;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .custom-select:focus {
            border-color: #2563eb;
            background-color: #0c1e38;
            box-shadow: 0 0 0 2px rgba(37, 99, 235, 0.25);
        }

        .user-meta-info {
            display: flex;
            flex-direction: column;
            gap: 1px;
        }

        .user-meta-name {
            font-size: 13.5px;
            font-weight: 700;
            color: #ffffff;
        }

        .user-meta-sub {
            font-size: 11px;
            color: #94a3b8;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .badge-role {
            font-size: 9.5px;
            font-weight: 700;
            padding: 1px 6px;
            border-radius: 4px;
            background: rgba(37, 99, 235, 0.2);
            color: #60a5fa;
            text-transform: uppercase;
        }

        /* Fast Action Buttons */
        .selector-actions {
            display: flex;
            gap: 8px;
            align-items: center;
        }

        .btn-action-outline {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            padding: 5px 12px;
            font-size: 11.5px;
            font-weight: 600;
            color: #cbd5e1;
            background: #091a33;
            border: 1px solid #16325c;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.2s ease;
        }

        .btn-action-outline:hover {
            background: rgba(255, 255, 255, 0.08);
            color: #ffffff;
            border-color: #2563eb;
        }

        /* Matrix Table Card */
        #permissionForm {
            flex: 1;
            min-height: 0;
            display: flex;
            flex-direction: column;
            gap: 6px;
            overflow: hidden;
        }

        .matrix-card {
            background: #0c1e38;
            border: 1px solid #16325c;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.25);
            overflow-y: auto;
            flex: 1;
            min-height: 0;
            margin-bottom: 0;
        }

        .matrix-card::-webkit-scrollbar {
            width: 7px;
            height: 7px;
        }

        .matrix-card::-webkit-scrollbar-track {
            background: #071324;
        }

        .matrix-card::-webkit-scrollbar-thumb {
            background: #2563eb;
            border-radius: 4px;
        }

        .matrix-table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        .matrix-table thead th {
            position: sticky;
            top: 0;
            z-index: 20;
            background: #091a33;
            color: #94a3b8;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            padding: 8px 12px;
            border-bottom: 1.5px solid #16325c;
            box-shadow: 0 1px 2px rgba(0,0,0,0.2);
        }

        .matrix-table thead th.text-center {
            text-align: center;
        }

        .section-header-row td {
            background: #091a33;
            font-size: 11px;
            font-weight: 700;
            color: #93c5fd;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            padding: 5px 12px;
            border-top: 1px solid #16325c;
            border-bottom: 1px solid #16325c;
        }

        .matrix-table tbody tr.module-row {
            border-bottom: 1px solid #16325c;
            transition: background 0.15s ease;
        }

        .matrix-table tbody tr.module-row:hover {
            background: rgba(255, 255, 255, 0.03);
        }

        .matrix-table tbody tr.module-row.sensitive-row {
            background: rgba(239, 68, 68, 0.03);
        }

        .matrix-table tbody tr.module-row.sensitive-row:hover {
            background: rgba(239, 68, 68, 0.08);
        }

        .matrix-table td {
            padding: 6px 12px;
            vertical-align: middle;
        }

        .module-info {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .module-icon-wrap {
            width: 28px;
            height: 28px;
            border-radius: 6px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 13px;
            flex-shrink: 0;
        }

        .module-icon-wrap.standard {
            background: rgba(37, 99, 235, 0.15);
            color: #38bdf8;
            border: 1px solid rgba(56, 189, 248, 0.25);
        }

        .module-icon-wrap.sensitive {
            background: rgba(239, 68, 68, 0.15);
            color: #f87171;
            border: 1px solid rgba(239, 68, 68, 0.25);
        }

        .module-title {
            font-size: 12px;
            font-weight: 700;
            color: #ffffff;
            display: flex;
            align-items: center;
            gap: 6px;
            margin-bottom: 1px;
        }

        .module-desc {
            font-size: 10.5px;
            color: #94a3b8;
            line-height: 1.25;
        }

        .badge-cat {
            font-size: 9px;
            font-weight: 700;
            padding: 1px 5px;
            border-radius: 4px;
            text-transform: uppercase;
        }

        .badge-cat.standard {
            background: rgba(16, 185, 129, 0.2);
            color: #34d399;
        }

        .badge-cat.sensitive {
            background: rgba(239, 68, 68, 0.2);
            color: #f87171;
            display: inline-flex;
            align-items: center;
            gap: 2px;
        }

        /* Checkbox Switch Styling */
        .perm-toggle-cell {
            text-align: center;
        }

        .perm-check-label {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            user-select: none;
        }

        .perm-checkbox {
            appearance: none;
            -webkit-appearance: none;
            width: 17px;
            height: 17px;
            border: 1.5px solid #334155;
            border-radius: 4px;
            background: #071324;
            cursor: pointer;
            position: relative;
            outline: none;
            transition: all 0.15s ease;
            margin: 0;
        }

        .perm-checkbox:hover {
            border-color: #2563eb;
        }

        .perm-checkbox:checked {
            background: #2563eb;
            border-color: #2563eb;
        }

        .perm-checkbox:checked::after {
            content: '';
            position: absolute;
            left: 5px;
            top: 1px;
            width: 4px;
            height: 9px;
            border: solid #ffffff;
            border-width: 0 2px 2px 0;
            transform: rotate(45deg);
        }

        /* Sensitive Checkbox Accent */
        .sensitive-row .perm-checkbox:checked {
            background: #ef4444;
            border-color: #ef4444;
        }

        /* Sticky Action Footer */
        .bottom-action-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #091a33;
            border: 1px solid #16325c;
            border-radius: 8px;
            padding: 6px 14px;
            box-shadow: 0 4px 14px rgba(0,0,0,0.25);
            flex-wrap: wrap;
            gap: 10px;
            flex-shrink: 0;
        }

        .save-notice {
            font-size: 11px;
            color: #94a3b8;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .save-notice strong {
            color: #ffffff;
        }

        .btn-save-primary {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 6px 18px;
            font-size: 12px;
            font-weight: 700;
            color: #ffffff;
            background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
            border: none;
            border-radius: 6px;
            cursor: pointer;
            box-shadow: 0 2px 8px rgba(37, 99, 235, 0.35);
            transition: all 0.2s ease;
        }

        .btn-save-primary:hover {
            background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);
            transform: translateY(-1px);
        }

        .btn-quick-row {
            padding: 2px 6px;
            font-size: 9.5px;
            font-weight: 600;
            background: #091a33;
            color: #94a3b8;
            border: 1px solid #16325c;
            border-radius: 4px;
            cursor: pointer;
            margin: 0 2px;
            transition: all 0.15s ease;
        }

        .btn-quick-row:hover {
            background: #16325c;
            color: #ffffff;
            border-color: #2563eb;
        }
    </style>
</head>
<body>

<div class="permission-page-wrapper">

    <!-- Header Bar with Back Nav & Stats -->
    <div class="permission-header-bar">
        <div style="display: flex; align-items: center; gap: 10px;">
            <a href="${createLink(uri: '/dashboard')}" class="subpage-back-arrow-btn" style="width: 30px; height: 30px; border-radius: 8px; background: rgba(37, 99, 235, 0.15); border: 1px solid rgba(56, 189, 248, 0.35); color: #38bdf8; display: inline-flex; align-items: center; justify-content: center; text-decoration: none;">
                <i class="bi bi-arrow-left"></i>
            </a>
            <div>
                <h1 style="font-size: 16px; font-weight: 700; color: #ffffff; margin: 0; display: flex; align-items: center; gap: 8px;">
                    <i class="bi bi-people-fill text-primary"></i> User Management
                </h1>
                <p style="font-size: 11px; color: #94a3b8; margin: 0;">Manage user accounts, module access privileges, and CRUD permissions.</p>
            </div>
        </div>
        <div class="stats-pills">
            <span class="stat-pill total"><i class="bi bi-people-fill"></i> ${users?.size() ?: 0} Users</span>
            <span class="stat-pill standard"><i class="bi bi-check-circle-fill"></i> ${totalStandard} Standard</span>
            <span class="stat-pill sensitive"><i class="bi bi-shield-fill-exclamation"></i> ${totalSensitive} Sensitive</span>
        </div>
    </div>

    <!-- User Selector Card -->
    <div class="user-selector-card">
        <div class="user-selector-left">
            <div class="user-avatar-circle">
                <g:if test="${selectedUser}">
                    ${(selectedUser.fullName ?: selectedUser.username).substring(0, Math.min(2, (selectedUser.fullName ?: selectedUser.username).length()))}
                </g:if>
                <g:else>U</g:else>
            </div>

            <!-- Form to Switch User -->
            <form id="userSelectForm" method="GET" action="${createLink(action: 'index')}">
                <div class="user-select-field">
                    <label for="userId">Select User to Manage</label>
                    <select id="userId" name="userId" class="custom-select" onchange="document.getElementById('userSelectForm').submit();">
                        <g:each in="${users}" var="u">
                            <option value="${u.id}" ${u.id == selectedUser?.id ? 'selected="selected"' : ''}>
                                ${u.fullName ?: u.username} (${u.email ?: u.username})
                            </option>
                        </g:each>
                    </select>
                </div>
            </form>

            <g:if test="${selectedUser}">
                <div class="user-meta-info">
                    <div class="user-meta-name">${selectedUser.fullName ?: selectedUser.username}</div>
                    <div class="user-meta-sub">
                        <span><i class="bi bi-envelope"></i> ${selectedUser.email ?: 'No email'}</span>
                        <span>â€¢</span>
                        <span><i class="bi bi-building"></i> ${selectedUser.company?.companyName ?: 'Individual Lender'}</span>
                        <span class="badge-role">${selectedUser.isAdmin() ? 'ADMINISTRATOR' : 'LENDER'}</span>
                    </div>
                </div>
            </g:if>
        </div>

        <div class="selector-actions">
            <button type="button" class="btn-action-outline" onclick="selectAllStandard();" title="Grant view & create on all standard modules">
                <i class="bi bi-check2-all text-success"></i> Select Standard
            </button>
            <form method="POST" action="${createLink(action: 'resetDefaults')}" style="display:inline;" onsubmit="return confirm('Reset all permissions for this user to system baseline defaults?');">
                <input type="hidden" name="userId" value="${selectedUser?.id}"/>
                <button type="submit" class="btn-action-outline text-danger" title="Reset all checkboxes back to system baseline defaults">
                    <i class="bi bi-arrow-counterclockwise"></i> Reset to Baseline
                </button>
            </form>
        </div>
    </div>

    <!-- Permission Matrix Form -->
    <g:if test="${selectedUser}">
        <form id="permissionForm" method="POST" action="${createLink(action: 'save')}">
            <input type="hidden" name="userId" value="${selectedUser.id}"/>

            <div class="matrix-card">
                <table class="matrix-table">
                    <thead>
                        <tr>
                            <th style="width: 44%;">Application Module & Feature</th>
                            <th class="text-center" style="width: 14%;">
                                View ðŸ‘ï¸
                                <div><button type="button" class="btn-quick-row" onclick="toggleColumn('view', true)">All</button><button type="button" class="btn-quick-row" onclick="toggleColumn('view', false)">None</button></div>
                            </th>
                            <th class="text-center" style="width: 14%;">
                                Create âž•
                                <div><button type="button" class="btn-quick-row" onclick="toggleColumn('create', true)">All</button><button type="button" class="btn-quick-row" onclick="toggleColumn('create', false)">None</button></div>
                            </th>
                            <th class="text-center" style="width: 14%;">
                                Edit / Write âœï¸
                                <div><button type="button" class="btn-quick-row" onclick="toggleColumn('edit', true)">All</button><button type="button" class="btn-quick-row" onclick="toggleColumn('edit', false)">None</button></div>
                            </th>
                            <th class="text-center" style="width: 14%;">
                                Delete ðŸ—‘ï¸
                                <div><button type="button" class="btn-quick-row" onclick="toggleColumn('delete', true)">All</button><button type="button" class="btn-quick-row" onclick="toggleColumn('delete', false)">None</button></div>
                            </th>
                        </tr>
                    </thead>
                    <tbody>

                        <!-- 1. STANDARD MODULES SECTION -->
                        <tr class="section-header-row">
                            <td colspan="5"><i class="bi bi-layers-fill text-primary"></i> Standard Operational Modules (Open to Lenders by Default)</td>
                        </tr>

                        <g:each in="${permissions.findAll { it.appModule?.category == 'STANDARD' }}" var="perm">
                            <tr class="module-row" id="row_${perm.moduleCode}">
                                <td>
                                    <div class="module-info">
                                        <div class="module-icon-wrap standard">
                                            <i class="bi ${perm.appModule?.icon ?: 'bi-folder'}"></i>
                                        </div>
                                        <div>
                                            <div class="module-title">
                                                ${perm.appModule?.displayName ?: perm.moduleCode}
                                                <span class="badge-cat standard">Standard</span>
                                            </div>
                                            <div class="module-desc">${perm.appModule?.description}</div>
                                        </div>
                                    </div>
                                </td>
                                <td class="perm-toggle-cell">
                                    <label class="perm-check-label">
                                        <input type="checkbox" name="perm_${perm.moduleCode}_view" value="true" class="perm-checkbox col-view" ${perm.canView ? 'checked="checked"' : ''}/>
                                    </label>
                                </td>
                                <td class="perm-toggle-cell">
                                    <label class="perm-check-label">
                                        <input type="checkbox" name="perm_${perm.moduleCode}_create" value="true" class="perm-checkbox col-create" ${perm.canCreate ? 'checked="checked"' : ''}/>
                                    </label>
                                </td>
                                <td class="perm-toggle-cell">
                                    <label class="perm-check-label">
                                        <input type="checkbox" name="perm_${perm.moduleCode}_edit" value="true" class="perm-checkbox col-edit" ${perm.canEdit ? 'checked="checked"' : ''}/>
                                    </label>
                                </td>
                                <td class="perm-toggle-cell">
                                    <label class="perm-check-label">
                                        <input type="checkbox" name="perm_${perm.moduleCode}_delete" value="true" class="perm-checkbox col-delete" ${perm.canDelete ? 'checked="checked"' : ''}/>
                                    </label>
                                </td>
                            </tr>
                        </g:each>

                        <!-- 2. SENSITIVE ADMIN MODULES SECTION -->
                        <tr class="section-header-row" style="background: #fef2f2; color: #991b1b; border-color: #fecdd3;">
                            <td colspan="5"><i class="bi bi-shield-fill-exclamation text-danger"></i> Sensitive Governance & Compliance Modules (Locked by Default)</td>
                        </tr>

                        <g:each in="${permissions.findAll { it.appModule?.category == 'SENSITIVE' }}" var="perm">
                            <tr class="module-row sensitive-row" id="row_${perm.moduleCode}">
                                <td>
                                    <div class="module-info">
                                        <div class="module-icon-wrap sensitive">
                                            <i class="bi ${perm.appModule?.icon ?: 'bi-shield-lock'}"></i>
                                        </div>
                                        <div>
                                            <div class="module-title">
                                                ${perm.appModule?.displayName ?: perm.moduleCode}
                                                <span class="badge-cat sensitive"><i class="bi bi-shield-fill"></i> Sensitive Admin</span>
                                            </div>
                                            <div class="module-desc">${perm.appModule?.description}</div>
                                        </div>
                                    </div>
                                </td>
                                <td class="perm-toggle-cell">
                                    <label class="perm-check-label">
                                        <input type="checkbox" name="perm_${perm.moduleCode}_view" value="true" class="perm-checkbox col-view" ${perm.canView ? 'checked="checked"' : ''}/>
                                    </label>
                                </td>
                                <td class="perm-toggle-cell">
                                    <label class="perm-check-label">
                                        <input type="checkbox" name="perm_${perm.moduleCode}_create" value="true" class="perm-checkbox col-create" ${perm.canCreate ? 'checked="checked"' : ''}/>
                                    </label>
                                </td>
                                <td class="perm-toggle-cell">
                                    <label class="perm-check-label">
                                        <input type="checkbox" name="perm_${perm.moduleCode}_edit" value="true" class="perm-checkbox col-edit" ${perm.canEdit ? 'checked="checked"' : ''}/>
                                    </label>
                                </td>
                                <td class="perm-toggle-cell">
                                    <label class="perm-check-label">
                                        <input type="checkbox" name="perm_${perm.moduleCode}_delete" value="true" class="perm-checkbox col-delete" ${perm.canDelete ? 'checked="checked"' : ''}/>
                                    </label>
                                </td>
                            </tr>
                        </g:each>

                    </tbody>
                </table>
            </div>

            <!-- Sticky Bottom Action Bar -->
            <div class="bottom-action-bar">
                <div class="save-notice">
                    <i class="bi bi-info-circle-fill text-primary"></i>
                    <span>Configuring access privileges for <strong>${selectedUser.fullName ?: selectedUser.username}</strong>. Unsaved changes take effect immediately on next page request.</span>
                </div>
                <div>
                    <button type="submit" class="btn-save-primary">
                        <i class="bi bi-check2-circle"></i> Save User Permissions
                    </button>
                </div>
            </div>

        </form>
    </g:if>

</div>

<script>
    function toggleColumn(actionType, checkState) {
        var checkboxes = document.querySelectorAll('.col-' + actionType);
        checkboxes.forEach(function(cb) {
            cb.checked = checkState;
        });
    }

    function selectAllStandard() {
        var standardRows = document.querySelectorAll('.module-row:not(.sensitive-row)');
        standardRows.forEach(function(row) {
            var viewCb = row.querySelector('.col-view');
            var createCb = row.querySelector('.col-create');
            if (viewCb) viewCb.checked = true;
            if (createCb && row.id.indexOf('GRIEVANCE_CREATE') !== -1) createCb.checked = true;
        });
    }
</script>

</body>
</html>

