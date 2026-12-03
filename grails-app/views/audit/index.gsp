<!doctype html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Audit Logs | E-Sevai Portal</title>
    <style>
        html body .app-main-canvas {
            overflow-y: hidden !important;
            overflow-x: hidden !important;
        }

        .audit-page-wrapper {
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

        .audit-viewport-card {
            background: #0c1e38;
            width: 100%;
            margin: 0;
            border-radius: 12px;
            border: 1px solid #16325c;
            box-shadow: 0 6px 24px rgba(0, 0, 0, 0.35);
            display: flex;
            flex-direction: column;
            flex: 1;
            min-height: 0;
            overflow: hidden;
            box-sizing: border-box;
        }

        .audit-card-header {
            padding: 10px 18px;
            border-bottom: 1.5px solid #16325c;
            background: #0c1e38;
            flex-shrink: 0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            flex-wrap: wrap;
        }

        .audit-title-wrap h2 {
            font-size: 17px;
            font-weight: 700;
            color: #ffffff;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .audit-title-wrap p {
            font-size: 11.5px;
            color: #94a3b8;
            margin: 2px 0 0;
        }

        .audit-tab-bar {
            display: flex;
            gap: 8px;
            padding: 6px 18px;
            background: #091a33;
            border-bottom: 1px solid #16325c;
            flex-shrink: 0;
        }

        .audit-tab-btn {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 5px 12px;
            font-size: 12px;
            font-weight: 600;
            color: #94a3b8;
            background: #0c1e38;
            border: 1px solid #16325c;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .audit-tab-btn:hover {
            color: #ffffff;
            background: #102749;
        }

        .audit-tab-btn.active {
            color: #ffffff;
            background: #2563eb;
            border-color: #2563eb;
            box-shadow: 0 2px 8px rgba(37, 99, 235, 0.35);
        }

        .audit-tab-badge {
            font-size: 10.5px;
            padding: 1px 6px;
            border-radius: 999px;
            background: rgba(255, 255, 255, 0.25);
            font-weight: 700;
        }

        .audit-tab-btn:not(.active) .audit-tab-badge {
            background: #16325c;
            color: #cbd5e1;
        }

        /* Inner Table Scroll Container */
        .audit-table-scroll-container {
            flex: 1;
            min-height: 0;
            height: 100%;
            overflow-y: scroll !important;
            overflow-x: auto;
            position: relative;
            background: #0c1e38;
        }

        .audit-table-scroll-container::-webkit-scrollbar {
            width: 7px;
            height: 7px;
        }

        .audit-table-scroll-container::-webkit-scrollbar-track {
            background: #091a33;
        }

        .audit-table-scroll-container::-webkit-scrollbar-thumb {
            background: #2563eb;
            border-radius: 4px;
        }

        .audit-data-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 13px;
            text-align: left;
        }

        .audit-data-table thead th {
            position: sticky;
            top: 0;
            z-index: 20;
            background: #091a33;
            color: #f1f5f9;
            font-size: 12.5px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            padding: 12px 14px;
            border-bottom: 2px solid #16325c;
            white-space: nowrap;
        }

        .audit-data-table tbody tr {
            border-bottom: 1px solid #16325c;
            transition: background 0.15s ease;
        }

        .audit-data-table tbody tr:hover {
            background: rgba(255, 255, 255, 0.04);
        }

        .audit-data-table td {
            padding: 11px 14px;
            vertical-align: middle;
            color: #ffffff;
        }

        .action-badge {
            display: inline-block;
            padding: 3px 10px;
            border-radius: 6px;
            font-size: 11px;
            font-weight: 700;
            white-space: nowrap;
        }

        .action-badge.login { background: rgba(16, 185, 129, 0.25); color: #86efac; border: 1px solid rgba(16, 185, 129, 0.45); }
        .action-badge.register { background: rgba(99, 102, 241, 0.25); color: #c7d2fe; border: 1px solid rgba(99, 102, 241, 0.45); }
        .action-badge.submit { background: rgba(14, 165, 233, 0.25); color: #7dd3fc; border: 1px solid rgba(14, 165, 233, 0.45); }
        .action-badge.audit { background: rgba(217, 70, 239, 0.25); color: #f5d0fe; border: 1px solid rgba(217, 70, 239, 0.45); }
        .action-badge.logout { background: rgba(148, 163, 184, 0.25); color: #f1f5f9; border: 1px solid rgba(148, 163, 184, 0.45); }
        .action-badge.page { background: rgba(59, 130, 246, 0.25); color: #bfdbfe; border: 1px solid rgba(59, 130, 246, 0.45); }

        .tab-pane {
            display: none;
            flex: 1;
            min-height: 0;
            overflow: hidden;
        }

        .tab-pane.active {
            display: flex;
            flex-direction: column;
            flex: 1;
            min-height: 0;
            overflow: hidden;
        }
    </style>
</head>
<body>

<div class="audit-page-wrapper">
    <!-- Top Back Navigation -->
    <div style="display: flex; align-items: center; justify-content: space-between; flex-shrink: 0;">
        <a href="${createLink(uri: '/dashboard')}" class="subpage-back-btn" style="margin-bottom: 0; padding: 4px 10px; font-size: 12px;">
            <i class="bi bi-arrow-left"></i> Back to Dashboard
        </a>
    </div>

    <div class="audit-viewport-card">

        <!-- Fixed Header -->
        <div class="audit-card-header">
            <div class="audit-title-wrap">
                <h2>
                    <i class="bi bi-shield-check text-primary"></i> System Audit & Activity Trail
                    <span style="background: rgba(239, 68, 68, 0.2); color: #fca5a5; border: 1px solid rgba(239, 68, 68, 0.4); font-size: 11px; font-weight: 700; padding: 2px 8px; border-radius: 6px;">COMPLIANCE VERIFIED</span>
                </h2>
                <p style="color: #cbd5e1; font-size: 13px; margin: 2px 0 0;">Complete historical log of every user navigation, form submission, and database record mutation.</p>
            </div>

            <div style="display: flex; gap: 8px; align-items: center;">
                <input type="text" id="auditSearchInput" placeholder="Filter logs by user, action, IP..." onkeyup="filterAuditRows();" 
                       style="padding: 7px 12px; font-size: 13px; background: #071324; color: #ffffff; border: 1px solid #16325c; border-radius: 6px; width: 260px; outline: none;"/>
            </div>
        </div>

        <!-- Tab Controls -->
        <div class="audit-tab-bar">
            <button type="button" class="audit-tab-btn active" id="tabBtn1" onclick="switchTab(1)">
                <i class="bi bi-person-lines-fill"></i> User Activity Trail
                <span class="audit-tab-badge">${totalManualLogs}</span>
            </button>
            <button type="button" class="audit-tab-btn" id="tabBtn2" onclick="switchTab(2)">
                <i class="bi bi-cpu-fill"></i> GORM Database Mutation Events
                <span class="audit-tab-badge">${totalPluginEvents}</span>
            </button>
        </div>

        <!-- Tab 1: User Activity Tracker (Inner Scrollable) -->
        <div class="tab-pane active" id="pane1">
            <div class="audit-table-scroll-container">
                <table class="audit-data-table" id="manualLogsTable">
                    <thead>
                        <tr>
                            <th style="width: 60px;">ID</th>
                            <th style="width: 180px;">User / Actor</th>
                            <th style="width: 140px;">Action Type</th>
                            <th style="width: 180px;">Page Visited / URI</th>
                            <th style="width: 70px;">Method</th>
                            <th>What They Did (Activity Details)</th>
                            <th style="width: 130px;">IP Address</th>
                            <th style="width: 190px;">Timestamp</th>
                        </tr>
                    </thead>
                    <tbody>
                        <g:each in="${manualLogs}" var="m">
                            <tr>
                                <td style="font-weight: 700; color: #38bdf8;">#${m.id}</td>
                                <td>
                                    <g:if test="${m.user}">
                                        <div style="font-weight: 700; color: #ffffff; font-size: 13.5px;">${m.user.fullName ?: m.user.username}</div>
                                        <div style="font-size: 11.5px; color: #cbd5e1;">${m.user.email ?: m.user.username}</div>
                                    </g:if>
                                    <g:else>
                                        <span style="color: #cbd5e1; font-style: italic;"><i class="bi bi-incognito"></i> Guest Visitor</span>
                                    </g:else>
                                </td>
                                <td>
                                    <g:set var="act" value="${m.action}"/>
                                    <span class="action-badge ${act == 'USER_LOGIN' ? 'login' : (act == 'USER_REGISTER' ? 'register' : (act == 'GRIEVANCE_SUBMIT' ? 'submit' : (act == 'AUDIT_VIEW' || act?.startsWith('PERMISSION') ? 'audit' : (act == 'USER_LOGOUT' ? 'logout' : 'page'))))}">
                                        ${act}
                                    </span>
                                </td>
                                <td>
                                    <code style="background: rgba(255, 255, 255, 0.08); padding: 3px 8px; border-radius: 4px; font-size: 12px; color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.25);">
                                        ${m.uri ?: (m.entityName ? '/' + m.entityName.toLowerCase() : '-')}
                                    </code>
                                </td>
                                <td>
                                    <span style="font-size: 11.5px; font-weight: 700; color: ${m.httpMethod == 'POST' ? '#fbbf24' : '#60a5fa'};">
                                        ${m.httpMethod ?: 'GET'}
                                    </span>
                                </td>
                                <td style="color: #ffffff; font-weight: 500; font-size: 13px; line-height: 1.5;">
                                    ${m.details}
                                </td>
                                <td style="font-family: monospace; color: #e2e8f0; font-size: 12px;">
                                    ${m.ipAddress ?: '127.0.0.1'}
                                </td>
                                <td style="color: #e2e8f0; font-size: 12px; white-space: nowrap;">
                                    ${m.dateCreated ? new java.text.SimpleDateFormat('dd MMM yyyy, hh:mm:ss a').format(m.dateCreated) : '-'}
                                </td>
                            </tr>
                        </g:each>
                        <g:if test="${!manualLogs}">
                            <tr>
                                <td colspan="8" style="padding: 32px; text-align: center; color: #cbd5e1;">
                                    No user activity logs recorded yet.
                                </td>
                            </tr>
                        </g:if>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Tab 2: Automated GORM Plugin Events (Inner Scrollable) -->
        <div class="tab-pane" id="pane2">
            <div class="audit-table-scroll-container">
                <table class="audit-data-table" id="pluginLogsTable">
                    <thead>
                        <tr>
                            <th style="width: 60px;">ID</th>
                            <th style="width: 100px;">Event</th>
                            <th style="width: 180px;">Entity / Class</th>
                            <th style="width: 140px;">Actor</th>
                            <th style="width: 150px;">Field Changed</th>
                            <th>Old Value</th>
                            <th>New Value</th>
                            <th style="width: 190px;">Timestamp</th>
                        </tr>
                    </thead>
                    <tbody>
                        <g:each in="${pluginEvents}" var="e">
                            <tr>
                                <td style="font-weight: 700; color: #38bdf8;">#${e.id}</td>
                                <td>
                                    <span style="display: inline-block; padding: 3px 10px; border-radius: 6px; font-size: 11px; font-weight: 700;
                                          background: ${e.eventName == 'INSERT' ? 'rgba(16, 185, 129, 0.25)' : (e.eventName == 'UPDATE' ? 'rgba(14, 165, 233, 0.25)' : 'rgba(239, 68, 68, 0.25)')};
                                          color: ${e.eventName == 'INSERT' ? '#86efac' : (e.eventName == 'UPDATE' ? '#7dd3fc' : '#fca5a5')};
                                          border: 1px solid ${e.eventName == 'INSERT' ? 'rgba(16, 185, 129, 0.45)' : (e.eventName == 'UPDATE' ? 'rgba(14, 165, 233, 0.45)' : 'rgba(239, 68, 68, 0.45)')};">
                                        ${e.eventName}
                                    </span>
                                </td>
                                <td style="font-family: monospace; color: #ffffff; font-weight: 600;">${e.className?.tokenize('.') ? e.className.tokenize('.').last() : e.className}</td>
                                <td style="font-weight: 700; color: #38bdf8;">${e.actor ?: 'system'}</td>
                                <td style="color: #60a5fa; font-weight: 600;">${e.propertyName ?: '-'}</td>
                                <td style="color: #fca5a5; max-width: 180px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;">${e.oldValue ?: '-'}</td>
                                <td style="color: #86efac; font-weight: 600; max-width: 180px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;">${e.newValue ?: '-'}</td>
                                <td style="color: #e2e8f0; font-size: 12px; white-space: nowrap;">${e.dateCreated ? new java.text.SimpleDateFormat('dd MMM yyyy, hh:mm:ss a').format(e.dateCreated) : '-'}</td>
                            </tr>
                        </g:each>
                        <g:if test="${!pluginEvents}">
                            <tr>
                                <td colspan="8" style="padding: 32px; text-align: center; color: #cbd5e1;">
                                    No automated plugin audit records logged yet.
                                </td>
                            </tr>
                        </g:if>
                    </tbody>
                </table>
            </div>
        </div>

    </div>
</div>

<script>
    function switchTab(tabIndex) {
        document.getElementById('pane1').classList.toggle('active', tabIndex === 1);
        document.getElementById('pane2').classList.toggle('active', tabIndex === 2);
        document.getElementById('tabBtn1').classList.toggle('active', tabIndex === 1);
        document.getElementById('tabBtn2').classList.toggle('active', tabIndex === 2);
    }

    function filterAuditRows() {
        var input = document.getElementById('auditSearchInput');
        var filter = input.value.toLowerCase();
        var rows = document.querySelectorAll('.audit-data-table tbody tr');
        rows.forEach(function(row) {
            var text = row.textContent.toLowerCase();
            row.style.display = text.indexOf(filter) > -1 ? '' : 'none';
        });
    }
</script>

</body>
</html>

