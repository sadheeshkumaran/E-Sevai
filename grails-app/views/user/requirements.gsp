<!doctype html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>My Requirements | E-Sevai Portal</title>
    <style>
        html body .app-main-canvas {
            overflow-y: hidden !important;
            overflow-x: hidden !important;
        }

        .requirements-page-wrapper {
            width: 100%;
            max-width: 1680px;
            height: 100% !important;
            max-height: 100% !important;
            margin: 0 auto;
            display: flex;
            flex-direction: column;
            padding: 4px 16px 8px;
            box-sizing: border-box;
            overflow: hidden;
            gap: 6px;
        }

        .requirements-header-bar {
            flex-shrink: 0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 8px;
        }

        .requirements-title-group {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .subpage-back-arrow-btn {
            width: 32px;
            height: 32px;
            border-radius: 8px;
            background: #0c1e38;
            border: 1px solid #16325c;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            color: #cbd5e1;
            text-decoration: none;
            font-size: 15px;
            transition: all 0.2s ease;
            flex-shrink: 0;
        }

        .subpage-back-arrow-btn:hover {
            background: rgba(37, 99, 235, 0.2);
            border-color: #2563eb;
            color: #ffffff;
        }

        .requirements-title-icon {
            width: 34px;
            height: 34px;
            border-radius: 8px;
            background: rgba(56, 189, 248, 0.15);
            border: 1px solid rgba(56, 189, 248, 0.35);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            color: #38bdf8;
            font-size: 17px;
            flex-shrink: 0;
        }

        .requirements-breadcrumb {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: #0c1e38;
            border: 1px solid #16325c;
            padding: 4px 10px;
            border-radius: 6px;
            font-size: 11.5px;
            color: #94a3b8;
        }

        .requirements-breadcrumb a {
            color: #38bdf8;
            text-decoration: none;
        }

        .requirements-breadcrumb span.active {
            color: #ffffff;
            font-weight: 600;
        }

        /* Top Action / Post Bar */
        .requirements-actions-bar {
            flex-shrink: 0;
            background: #0c1e38;
            border: 1px solid #16325c;
            border-radius: 9px;
            padding: 6px 14px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 8px;
            box-shadow: 0 4px 14px rgba(0,0,0,0.25);
        }

        .btn-post-toggle {
            background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
            color: #ffffff;
            border: none;
            padding: 0 14px;
            height: 29px;
            border-radius: 6px;
            font-size: 11.5px;
            font-weight: 700;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            box-shadow: 0 2px 8px rgba(37, 99, 235, 0.35);
            transition: all 0.2s;
        }

        .btn-post-toggle:hover {
            background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);
        }

        /* Collapsible Form Section */
        #newRequirementSection {
            flex-shrink: 0;
            background: #071324;
            border: 1px solid #1d4ed8;
            border-radius: 9px;
            padding: 10px 14px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.4);
            max-height: 420px;
            overflow-y: auto;
        }

        .form-row-compact {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 8px;
            margin-bottom: 8px;
        }

        .form-row-compact label {
            display: block;
            font-size: 11px;
            font-weight: 600;
            color: #cbd5e1;
            margin-bottom: 3px;
        }

        .form-row-compact input,
        .form-row-compact select {
            width: 100%;
            height: 28px;
            background: #0c1e38;
            border: 1px solid #16325c;
            border-radius: 5px;
            color: #ffffff;
            padding: 0 8px;
            font-size: 11.5px;
            outline: none;
            box-sizing: border-box;
        }

        /* Table Card */
        .requirements-table-card {
            flex: 1;
            min-height: 0;
            background: #0c1e38;
            border: 1px solid #16325c;
            border-radius: 9px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.3);
            display: flex;
            flex-direction: column;
            overflow: hidden;
            box-sizing: border-box;
        }

        .requirements-table-scroll {
            flex: 1;
            min-height: 0;
            overflow-y: auto;
            overflow-x: auto;
        }

        .requirements-table-scroll::-webkit-scrollbar {
            width: 6px;
            height: 6px;
        }
        .requirements-table-scroll::-webkit-scrollbar-track {
            background: #071324;
        }
        .requirements-table-scroll::-webkit-scrollbar-thumb {
            background: #16325c;
            border-radius: 3px;
        }

        table.requirements-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 12px;
            text-align: left;
        }

        table.requirements-table thead {
            position: sticky;
            top: 0;
            background: #091a33;
            z-index: 2;
            border-bottom: 2px solid #16325c;
        }

        table.requirements-table th {
            padding: 8px 12px;
            font-size: 11px;
            font-weight: 700;
            color: #94a3b8;
            text-transform: uppercase;
            letter-spacing: 0.4px;
            white-space: nowrap;
        }

        table.requirements-table td {
            padding: 7px 12px;
            border-bottom: 1px solid #16325c;
            color: #cbd5e1;
            vertical-align: middle;
        }

        table.requirements-table tr:hover {
            background: rgba(37, 99, 235, 0.05);
        }
    </style>
</head>
<body>

<div class="requirements-page-wrapper">

    <!-- Top Navigation Header -->
    <div class="requirements-header-bar">
        <div class="requirements-title-group">
            <a href="${createLink(uri: '/dashboard')}" class="subpage-back-arrow-btn" title="Back to Dashboard">
                <i class="bi bi-arrow-left"></i>
            </a>
            <span class="requirements-title-icon">
                <i class="bi bi-briefcase"></i>
            </span>
            <div>
                <h1 style="font-size: 16px; font-weight: 800; color: #ffffff; margin: 0; line-height: 1.2;">My Requirements</h1>
                <p style="font-size: 11px; color: #94a3b8; margin: 2px 0 0;">Post and manage capital supply or loan requirement proposals to match with verified lenders</p>
            </div>
        </div>

        <div style="display: flex; align-items: center; gap: 8px;">
            <g:if test="${isAdmin}">
                <span style="background: rgba(37, 99, 235, 0.2); color: #60a5fa; border: 1px solid rgba(37, 99, 235, 0.35); font-size: 10.5px; font-weight: 700; padding: 2px 8px; border-radius: 5px;">ADMIN OVERVIEW</span>
            </g:if>
            <div class="requirements-breadcrumb">
                <a href="${createLink(uri: '/')}"><i class="bi bi-house-door-fill"></i></a>
                <span>&gt;</span>
                <span class="active">My Requirements</span>
            </div>
        </div>
    </div>

    <!-- Actions & Filter Bar -->
    <div class="requirements-actions-bar">
        <div style="display: flex; align-items: center; gap: 8px;">
            <span style="font-size: 11.5px; color: #94a3b8;">
                <i class="bi bi-people" style="color: #38bdf8;"></i> Peer Capital Matching Directory
            </span>
        </div>
        <button type="button" onclick="toggleRequirementForm()" class="btn-post-toggle" id="toggleFormBtn">
            <i class="bi bi-plus-circle"></i> Post New Requirement
        </button>
    </div>

    <!-- Collapsible Form -->
    <div id="newRequirementSection" style="display: none;">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 8px; border-bottom: 1px solid #16325c; padding-bottom: 4px;">
            <div style="font-size: 13px; font-weight: 700; color: #ffffff; display: flex; align-items: center; gap: 6px;">
                <i class="bi bi-pencil-square" style="color: #38bdf8;"></i> Post Capital or Loan Requirement
            </div>
            <button type="button" onclick="toggleRequirementForm()" style="background: transparent; border: none; color: #94a3b8; font-size: 16px; cursor: pointer;">
                <i class="bi bi-x-lg"></i>
            </button>
        </div>

        <form action="${createLink(controller: 'user', action: 'saveRequirement')}" method="POST" id="requirementForm">
            <!-- Section 1: Loan Demand & Requirements -->
            <div style="font-size: 11px; font-weight: 700; color: #38bdf8; text-transform: uppercase; margin-bottom: 4px; display: flex; align-items: center; gap: 4px;">
                <i class="bi bi-wallet2"></i> 1. Loan Demand &amp; Requirements
            </div>
            <div class="form-row-compact">
                <div>
                    <label>Requirement Type *</label>
                    <select name="requirementType" required>
                        <option value="BORROWER_LOAN">Seeking Loan / Borrowing</option>
                        <option value="LENDER_CAPITAL">Offering Capital / Lending</option>
                    </select>
                </div>
                <div>
                    <label>Title / Purpose Summary *</label>
                    <input type="text" name="title" required placeholder="e.g. Working Capital for Business Expansion"/>
                </div>
                <div>
                    <label>Amount (â‚¹) *</label>
                    <input type="number" step="0.01" min="1000" name="amount" required placeholder="e.g. 200000"/>
                </div>
                <div>
                    <label>Tenure (Months)</label>
                    <input type="number" min="1" max="360" name="tenureMonths" placeholder="e.g. 12"/>
                </div>
                <div>
                    <label>Target Interest Rate (% p.a.)</label>
                    <input type="number" step="0.1" min="0" max="100" name="interestRate" placeholder="e.g. 14.5"/>
                </div>
                <div>
                    <label>Stated Purpose</label>
                    <input type="text" name="purpose" placeholder="e.g. Business Working Capital, Equipment, Renovation"/>
                </div>
            </div>

            <!-- Section 2: Employment & Income Verification -->
            <div style="font-size: 11px; font-weight: 700; color: #34d399; text-transform: uppercase; margin: 8px 0 4px; display: flex; align-items: center; gap: 4px;">
                <i class="bi bi-briefcase-fill"></i> 2. Employment &amp; Income Verification
            </div>
            <div class="form-row-compact">
                <div>
                    <label>Employer / Workplace / Firm *</label>
                    <input type="text" name="employer" value="${user?.officeName ?: user?.occupation ?: ''}" placeholder="e.g. Tech Mahindra Ltd (OMR, Chennai)"/>
                </div>
                <div>
                    <label>Designation / Role</label>
                    <input type="text" name="designation" value="${user?.occupation ?: ''}" placeholder="e.g. Senior Lead Specialist"/>
                </div>
                <div>
                    <label>Net Monthly Salary (â‚¹) *</label>
                    <input type="number" step="100" min="0" name="monthlySalary" value="${user?.monthlyIncome ?: ''}" placeholder="e.g. 75000"/>
                </div>
            </div>

            <!-- Section 3: Property Details, Ongoing Loans & Standing -->
            <div style="font-size: 11px; font-weight: 700; color: #fbbf24; text-transform: uppercase; margin: 8px 0 4px; display: flex; align-items: center; gap: 4px;">
                <i class="bi bi-house-door-fill"></i> 3. Property Details, Ongoing Loans &amp; Previous Standing
            </div>
            <div class="form-row-compact">
                <div>
                    <label>Property Details (Houses, Plots, Commercial)</label>
                    <input type="text" name="propertyDetails" placeholder="e.g. Own House (2 Floors in Anna Nagar) + 1 Commercial Shop"/>
                </div>
                <div>
                    <label>Any Previous Loan Dues Remaining? (â‚¹)</label>
                    <input type="number" step="1" min="0" name="existingLoansDues" placeholder="0 if clean / no dues"/>
                </div>
                <div>
                    <label>Ongoing Active Loans (Count)</label>
                    <input type="number" min="0" max="20" name="activeLoansCount" placeholder="e.g. 0 or 1"/>
                </div>
                <div>
                    <label>Collateral / Security Offered</label>
                    <input type="text" name="collateralDetails" placeholder="e.g. Property Documents / Gold / Cheques"/>
                </div>
            </div>

            <div style="display: flex; justify-content: flex-end; gap: 8px;">
                <button type="button" onclick="toggleRequirementForm()" style="background: transparent; border: 1px solid #16325c; color: #94a3b8; padding: 0 12px; height: 28px; border-radius: 5px; font-size: 11.5px; cursor: pointer;">
                    Cancel
                </button>
                <button type="submit" style="background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%); color: white; border: none; padding: 0 16px; height: 28px; border-radius: 5px; font-size: 11.5px; font-weight: 700; cursor: pointer;">
                    <i class="bi bi-send-check"></i> Submit Requirement
                </button>
            </div>
        </form>
    </div>

    <!-- Main Requirements Table Card -->
    <div class="requirements-table-card">
        <div class="requirements-table-scroll">
            <table class="requirements-table">
                <thead>
                    <tr>
                        <g:if test="${isAdmin || isLender}">
                            <th>Borrower / Contact</th>
                        </g:if>
                        <th>Requirement</th>
                        <th>Type</th>
                        <th>Amount</th>
                        <th>Tenure &amp; Rate</th>
                        <th>Collateral / Security</th>
                        <th>Status</th>
                        <th>Posted Date</th>
                        <g:if test="${isAdmin || isLender}">
                            <th style="text-align: right;">Action</th>
                        </g:if>
                    </tr>
                </thead>
                <tbody>
                    <g:each in="${requirements}" var="req">
                        <tr>
                            <g:if test="${isAdmin || isLender}">
                                <td>
                                    <div style="font-weight: 700; color: #ffffff; font-size: 12.5px;">${req.user?.fullName ?: req.user?.username}</div>
                                    <div style="font-size: 11px; color: #38bdf8; font-family: monospace;">
                                        <i class="bi bi-telephone-fill" style="font-size: 10px;"></i> ${req.user?.mobile ?: 'No Phone'}
                                    </div>
                                    <div style="font-size: 10px; color: #94a3b8;">${req.user?.city ?: 'Tamil Nadu'}</div>
                                </td>
                            </g:if>
                            <td>
                                <div style="font-weight: 700; color: #ffffff;">${req.title}</div>
                                <g:if test="${req.purpose}">
                                    <div style="font-size: 10.5px; color: #94a3b8; max-width: 280px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;">${req.purpose}</div>
                                </g:if>
                            </td>
                            <td>
                                <g:if test="${req.requirementType == 'LENDER_CAPITAL'}">
                                    <span style="background: rgba(16, 185, 129, 0.15); color: #34d399; border: 1px solid rgba(16, 185, 129, 0.35); padding: 2px 7px; border-radius: 4px; font-size: 10px; font-weight: 700;">
                                        <i class="bi bi-cash-stack"></i> CAPITAL SUPPLY
                                    </span>
                                </g:if>
                                <g:else>
                                    <span style="background: rgba(37, 99, 235, 0.15); color: #60a5fa; border: 1px solid rgba(37, 99, 235, 0.35); padding: 2px 7px; border-radius: 4px; font-size: 10px; font-weight: 700;">
                                        <i class="bi bi-wallet2"></i> SEEKING LOAN
                                    </span>
                                </g:else>
                            </td>
                            <td style="font-weight: 700; color: #38bdf8; font-family: monospace; font-size: 12.5px;">
                                â‚¹<g:formatNumber number="${req.amount ?: 0}" format="#,##0.00"/>
                            </td>
                            <td style="color: #cbd5e1; font-size: 11.5px;">
                                <div>${req.tenureMonths ? req.tenureMonths + ' Mos' : 'Flexible'}</div>
                                <div style="font-size: 10.5px; color: #94a3b8;">${req.interestRate ? req.interestRate + '% p.a.' : 'Negotiable'}</div>
                            </td>
                            <td style="color: #cbd5e1; font-size: 11px;">
                                ${req.collateralDetails ?: 'Not specified'}
                            </td>
                            <td>
                                <g:set var="rst" value="${req.status ?: 'OPEN'}"/>
                                <span style="display: inline-block; padding: 2px 7px; border-radius: 999px; font-size: 10px; font-weight: 700;
                                      background: ${rst == 'MATCHED' || rst == 'FULFILLED' ? 'rgba(16, 185, 129, 0.15)' : (rst == 'OPEN' ? 'rgba(56, 189, 248, 0.15)' : 'rgba(245, 158, 11, 0.15)')};
                                      color: ${rst == 'MATCHED' || rst == 'FULFILLED' ? '#34d399' : (rst == 'OPEN' ? '#38bdf8' : '#fbbf24')};
                                      border: 1px solid ${rst == 'MATCHED' || rst == 'FULFILLED' ? 'rgba(16, 185, 129, 0.35)' : (rst == 'OPEN' ? 'rgba(56, 189, 248, 0.35)' : 'rgba(245, 158, 11, 0.35)')};">
                                    ${rst}
                                </span>
                            </td>
                            <td style="color: #94a3b8; font-size: 11px; white-space: nowrap;">
                                ${req.dateCreated ? new java.text.SimpleDateFormat("dd MMM yyyy").format(req.dateCreated) : '-'}
                            </td>
                            <g:if test="${isAdmin || isLender}">
                                <td style="text-align: right; white-space: nowrap;">
                                    <g:if test="${req.user?.mobile}">
                                        <a href="tel:${req.user?.mobile}" style="background: rgba(37, 99, 235, 0.2); border: 1px solid #2563eb; color: #60a5fa; padding: 3px 8px; border-radius: 5px; font-size: 11px; font-weight: 600; text-decoration: none; display: inline-flex; align-items: center; gap: 4px; margin-right: 4px;" title="Call Borrower">
                                            <i class="bi bi-telephone-fill"></i> Call
                                        </a>
                                    </g:if>
                                    <a href="${createLink(controller: 'grievance', action: 'searchDefaulter', params: [search: req.user?.mobile ?: req.user?.fullName])}" style="background: rgba(16, 185, 129, 0.15); border: 1px solid #10b981; color: #34d399; padding: 3px 8px; border-radius: 5px; font-size: 11px; font-weight: 600; text-decoration: none; display: inline-flex; align-items: center; gap: 4px;" title="Verify Borrower Background / Defaults">
                                        <i class="bi bi-shield-check"></i> Verify
                                    </a>
                                </td>
                            </g:if>
                        </tr>
                    </g:each>

                    <g:if test="${!requirements}">
                        <tr>
                            <td colspan="${(isAdmin || isLender) ? 9 : 7}" style="padding: 30px; text-align: center; color: #94a3b8;">
                                <i class="bi bi-briefcase" style="font-size: 26px; display: block; margin-bottom: 4px; color: #64748b;"></i>
                                <div style="font-size: 13.5px; font-weight: 600; color: #cbd5e1; margin-bottom: 2px;">No requirements posted yet</div>
                                <div style="font-size: 11.5px; margin-bottom: 10px;">Post your first borrowing need or capital supply offering to match with peer lenders.</div>
                                <button type="button" onclick="toggleRequirementForm()" style="background: #2563eb; color: white; border: none; padding: 5px 14px; border-radius: 6px; font-size: 11.5px; font-weight: 600; cursor: pointer;">
                                    <i class="bi bi-plus-circle"></i> Post Requirement Now
                                </button>
                            </td>
                        </tr>
                    </g:if>
                </tbody>
            </table>
        </div>

        <!-- Table Footer -->
        <div style="padding: 4px 12px; background: #071324; border-top: 1px solid #16325c; display: flex; align-items: center; justify-content: space-between; font-size: 11px; color: #94a3b8; flex-shrink: 0;">
            <div>
                <i class="bi bi-briefcase" style="color: #38bdf8;"></i> Peer Loan Requirements Registry
            </div>
            <div>
                Total Postings: <strong>${requirements?.size() ?: 0}</strong>
            </div>
        </div>
    </div>

</div>

<script>
    function toggleRequirementForm() {
        var el = document.getElementById('newRequirementSection');
        if (!el) return;
        if (el.style.display === 'none' || el.style.display === '') {
            el.style.display = 'block';
        } else {
            el.style.display = 'none';
        }
    }
</script>

</body>
</html>

