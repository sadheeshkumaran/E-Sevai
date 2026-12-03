<!doctype html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Lender Preferences | E-Sevai Portal</title>
    <style>
        html body .app-main-canvas {
            overflow-y: hidden !important;
            overflow-x: hidden !important;
        }

        .pref-page-container {
            height: 100%;
            max-height: 100%;
            display: flex;
            flex-direction: column;
            padding: 10px 18px 12px;
            box-sizing: border-box;
            gap: 8px;
            overflow: hidden;
        }

        .subpage-back-arrow-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 34px;
            height: 34px;
            border-radius: 8px;
            background: rgba(37, 99, 235, 0.15);
            border: 1px solid rgba(56, 189, 248, 0.35);
            color: #38bdf8;
            font-size: 15px;
            text-decoration: none;
            transition: all 0.2s ease;
            flex-shrink: 0;
        }
        .subpage-back-arrow-btn:hover {
            background: rgba(37, 99, 235, 0.3);
            color: #ffffff;
            transform: translateX(-2px);
        }

        /* Top Header Row */
        .pref-header-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-shrink: 0;
            padding: 2px 2px;
        }

        .pref-header-title {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .pref-gear-icon {
            width: 36px;
            height: 36px;
            border-radius: 9px;
            background: rgba(37, 99, 235, 0.2);
            border: 1px solid rgba(56, 189, 248, 0.35);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #38bdf8;
            font-size: 18px;
        }

        .pref-breadcrumb {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 12.5px;
            color: #94a3b8;
        }
        .pref-breadcrumb a {
            color: #94a3b8;
            text-decoration: none;
        }
        .pref-breadcrumb a:hover {
            color: #38bdf8;
        }
        .pref-breadcrumb .active {
            color: #38bdf8;
            font-weight: 600;
        }

        /* Top Summary Strip (5 Cards) */
        .pref-summary-strip {
            display: grid;
            grid-template-columns: 1.3fr 1.15fr 1fr 1.05fr 1.25fr;
            gap: 10px;
            flex-shrink: 0;
        }

        .summary-metric-card {
            background: #0c1e38;
            border: 1px solid #16325c;
            border-radius: 9px;
            padding: 7px 12px;
            display: flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        }

        .summary-metric-icon {
            width: 34px;
            height: 34px;
            border-radius: 8px;
            background: rgba(37, 99, 235, 0.2);
            color: #38bdf8;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 17px;
            flex-shrink: 0;
        }

        .summary-metric-info {
            min-width: 0;
            overflow: hidden;
        }

        .summary-metric-label {
            font-size: 10.5px;
            font-weight: 600;
            color: #94a3b8;
            text-transform: uppercase;
            letter-spacing: 0.4px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .summary-metric-value {
            font-size: 13.5px;
            font-weight: 700;
            color: #ffffff;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        /* Prerequisite Alert Banner */
        .prereq-alert-banner {
            background: linear-gradient(135deg, rgba(120, 53, 15, 0.35) 0%, rgba(146, 64, 14, 0.25) 100%);
            border: 1px solid rgba(245, 158, 11, 0.55);
            border-left: 4px solid #f59e0b;
            border-radius: 8px;
            padding: 8px 16px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            flex-shrink: 0;
            box-sizing: border-box;
            animation: fadeInBanner 0.3s ease;
        }

        @keyframes fadeInBanner {
            from { opacity: 0; transform: translateY(-4px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .prereq-alert-left {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .prereq-alert-icon {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background: rgba(245, 158, 11, 0.25);
            color: #fbbf24;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            flex-shrink: 0;
        }

        .prereq-alert-actions {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-shrink: 0;
        }

        .btn-prereq-action {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 12px;
            font-weight: 700;
            padding: 6px 13px;
            border-radius: 7px;
            text-decoration: none;
            transition: all 0.15s ease;
        }

        .btn-prereq-action.warning {
            background: #d97706;
            color: #ffffff;
            border: 1px solid #f59e0b;
        }
        .btn-prereq-action.warning:hover {
            background: #b45309;
            color: #ffffff;
        }

        .btn-prereq-action.info {
            background: #0284c7;
            color: #ffffff;
            border: 1px solid #38bdf8;
        }
        .btn-prereq-action.info:hover {
            background: #0369a1;
            color: #ffffff;
        }

        .prereq-badge-complete {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            background: rgba(16, 185, 129, 0.2);
            border: 1px solid rgba(16, 185, 129, 0.4);
            color: #34d399;
            font-size: 11.5px;
            font-weight: 700;
            padding: 5px 10px;
            border-radius: 6px;
        }

        /* ONE MASTER BOX (Mentor's single-card unified layout) */
        .pref-master-card {
            background: #0c1e38;
            border: 1px solid #16325c;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
            display: flex;
            flex-direction: column;
            flex: 1;
            min-height: 0;
            overflow: hidden;
            box-sizing: border-box;
        }

        .pref-master-header {
            padding: 8px 16px;
            background: rgba(7, 19, 36, 0.65);
            border-bottom: 1px solid #16325c;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-shrink: 0;
        }

        .pref-master-title {
            font-size: 14px;
            font-weight: 800;
            color: #ffffff;
            display: flex;
            align-items: center;
            gap: 8px;
            margin: 0;
        }

        .pref-master-meta {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .badge-live-engine {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            background: rgba(56, 189, 248, 0.12);
            border: 1px solid rgba(56, 189, 248, 0.35);
            color: #38bdf8;
            font-size: 11px;
            font-weight: 700;
            padding: 3px 9px;
            border-radius: 6px;
        }

        .badge-status-pill {
            font-size: 11px;
            font-weight: 700;
            padding: 3px 10px;
            border-radius: 6px;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }
        .badge-status-pill.ready {
            background: rgba(16, 185, 129, 0.2);
            color: #34d399;
            border: 1px solid rgba(16, 185, 129, 0.4);
        }
        .badge-status-pill.pending {
            background: rgba(245, 158, 11, 0.2);
            color: #fbbf24;
            border: 1px solid rgba(245, 158, 11, 0.4);
        }

        /* 2-Pane Master Body */
        .pref-master-body {
            flex: 1;
            min-height: 0;
            display: grid;
            grid-template-columns: 1fr 1.15fr;
            gap: 14px;
            padding: 10px 14px;
            overflow: hidden;
            box-sizing: border-box;
        }

        /* Sleek custom scrollbars for inner scrolling with high-contrast visibility */
        .pref-left-pane::-webkit-scrollbar,
        .doc-list-scroll::-webkit-scrollbar {
            width: 7px;
        }
        .pref-left-pane::-webkit-scrollbar-track,
        .doc-list-scroll::-webkit-scrollbar-track {
            background: rgba(7, 19, 36, 0.7);
            border-radius: 4px;
        }
        .pref-left-pane::-webkit-scrollbar-thumb,
        .doc-list-scroll::-webkit-scrollbar-thumb {
            background: #2563eb;
            border-radius: 4px;
        }
        .pref-left-pane::-webkit-scrollbar-thumb:hover,
        .doc-list-scroll::-webkit-scrollbar-thumb:hover {
            background: #38bdf8;
        }

        .pref-left-pane,
        .doc-list-scroll {
            scrollbar-width: thin;
            scrollbar-color: #2563eb rgba(7, 19, 36, 0.7);
        }

        /* Left Column: Financial & Repayment Parameters */
        .pref-left-pane {
            display: flex;
            flex-direction: column;
            gap: 8px;
            overflow-y: auto !important;
            min-height: 0;
            padding-right: 6px;
        }

        .pref-section-title {
            font-size: 11.5px;
            font-weight: 700;
            color: #60a5fa;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            display: flex;
            align-items: center;
            gap: 6px;
            margin: 1px 0 0 0;
            border-bottom: 1px dashed rgba(22, 50, 92, 0.8);
            padding-bottom: 2px;
        }

        .pref-dual-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 8px;
        }

        .pref-field-group {
            display: flex;
            flex-direction: column;
            gap: 2px;
        }

        .pref-field-group label {
            font-size: 11px;
            font-weight: 600;
            color: #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin: 0 0 1px 0 !important;
        }

        .pref-field-group label span.req {
            color: #f87171;
            font-weight: 700;
        }

        .input-wrap-rupee, .input-wrap-suffix {
            position: relative;
            width: 100%;
        }

        .input-wrap-rupee .sym-rupee {
            position: absolute;
            left: 10px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 12px;
            font-weight: 700;
            pointer-events: none;
        }

        .input-wrap-rupee input {
            padding-left: 24px !important;
        }

        .input-wrap-suffix .suffix {
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 11px;
            pointer-events: none;
        }

        .pref-input, .pref-select {
            height: 29px;
            background: #071324;
            border: 1px solid #16325c;
            border-radius: 6px;
            color: #ffffff;
            font-size: 11.5px;
            padding: 0 10px;
            width: 100%;
            box-sizing: border-box;
            outline: none;
            transition: border-color 0.15s, box-shadow 0.15s;
        }

        .pref-input:focus, .pref-select:focus {
            border-color: #38bdf8;
            box-shadow: 0 0 0 1px rgba(56, 189, 248, 0.3);
        }

        /* Interest Cycle Segmented Pills */
        .cycle-pills-bar {
            display: flex;
            align-items: stretch;
            background: #071324;
            border: 1px solid #16325c;
            border-radius: 6px;
            padding: 2px;
            gap: 3px;
            height: 29px;
            box-sizing: border-box;
            width: 100%;
        }

        .cycle-pill-opt {
            flex: 1;
            height: 100% !important;
            margin: 0 !important;
            padding: 0 8px !important;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            font-weight: 700;
            color: #94a3b8;
            border-radius: 5px;
            cursor: pointer;
            transition: all 0.15s ease;
            user-select: none;
            box-sizing: border-box;
            line-height: 1 !important;
            border: none !important;
        }

        .cycle-pill-opt input[type="radio"] {
            position: absolute !important;
            opacity: 0 !important;
            width: 0 !important;
            height: 0 !important;
            margin: 0 !important;
            pointer-events: none !important;
        }

        .cycle-pill-opt span {
            display: inline-block;
            line-height: 1;
            margin: 0;
            padding: 0;
        }

        .cycle-pill-opt:hover {
            color: #ffffff;
            background: rgba(255, 255, 255, 0.04);
        }

        .cycle-pill-opt.active {
            background: #2563eb !important;
            color: #ffffff !important;
            box-shadow: 0 1px 4px rgba(37, 99, 235, 0.4);
        }

        /* Payment Method Check-Cards */
        .payment-methods-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 6px;
        }

        .pay-method-card {
            background: #071324;
            border: 1px solid #16325c;
            border-radius: 6px;
            padding: 4px 8px;
            display: flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            transition: all 0.15s;
            user-select: none;
            min-height: 34px;
        }

        .pay-method-card:hover {
            border-color: #2563eb;
            background: rgba(37, 99, 235, 0.08);
        }

        .pay-method-card.active {
            border-color: #38bdf8;
            background: rgba(56, 189, 248, 0.12);
        }

        .pay-method-card input[type="checkbox"] {
            accent-color: #2563eb;
            width: 14px;
            height: 14px;
            margin: 0;
            cursor: pointer;
            flex-shrink: 0;
        }

        .pay-method-card .text {
            font-size: 11px;
            font-weight: 600;
            color: #e2e8f0;
            line-height: 1.15;
        }

        .pay-method-card .text small {
            display: block;
            font-size: 9px;
            color: #94a3b8;
            margin-top: 1px;
        }

        /* Right Column: Required Documents Grid & Real-time Verification */
        .pref-right-pane {
            display: flex;
            flex-direction: column;
            gap: 8px;
            overflow: hidden;
            min-height: 0;
            background: rgba(7, 19, 36, 0.4);
            border: 1px solid #16325c;
            border-radius: 9px;
            padding: 8px 12px;
        }

        .doc-list-scroll {
            flex: 1;
            min-height: 0;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
            gap: 6px;
            padding-right: 6px;
        }

        .doc-item-row {
            background: #0c1e38;
            border: 1px solid #16325c;
            border-radius: 7px;
            padding: 9px 12px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
            cursor: pointer;
            transition: all 0.15s;
        }

        .doc-item-row:hover {
            border-color: rgba(56, 189, 248, 0.5);
            background: #102749;
        }

        .doc-item-row.is-active {
            border-left: 3px solid #38bdf8;
            background: rgba(12, 30, 56, 0.95);
        }

        .doc-item-row.is-optional {
            opacity: 0.6;
            border-left: 3px solid transparent;
        }

        .doc-item-left {
            display: flex;
            align-items: center;
            gap: 10px;
            min-width: 0;
            flex: 1;
        }

        .doc-item-left input[type="checkbox"] {
            accent-color: #2563eb;
            width: 18px;
            height: 18px;
            margin: 0;
            cursor: pointer;
            flex-shrink: 0;
        }

        .doc-meta-title {
            font-size: 13px;
            font-weight: 700;
            color: #ffffff;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .doc-meta-sub {
            font-size: 11px;
            color: #94a3b8;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            margin-top: 1px;
        }

        .doc-item-right {
            display: flex;
            align-items: center;
            gap: 6px;
            flex-shrink: 0;
        }

        .doc-status-badge {
            font-size: 11px;
            font-weight: 700;
            padding: 3px 9px;
            border-radius: 5px;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            white-space: nowrap;
            transition: all 0.2s ease;
        }
        .doc-status-badge.mandated {
            background: rgba(37, 99, 235, 0.2);
            border: 1px solid rgba(56, 189, 248, 0.45);
            color: #38bdf8;
        }
        .doc-status-badge.optional {
            background: rgba(148, 163, 184, 0.12);
            border: 1px solid rgba(148, 163, 184, 0.25);
            color: #94a3b8;
        }

        .btn-doc-upload {
            background: rgba(37, 99, 235, 0.2);
            border: 1px solid rgba(56, 189, 248, 0.35);
            color: #38bdf8;
            border-radius: 6px;
            padding: 4px 10px;
            font-size: 11.5px;
            font-weight: 700;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            transition: all 0.15s;
            height: 29px;
            box-sizing: border-box;
        }
        .btn-doc-upload:hover {
            background: #2563eb;
            color: #ffffff;
            border-color: #38bdf8;
        }
        .btn-doc-upload.btn-replace {
            background: rgba(56, 189, 248, 0.15);
            border-color: rgba(56, 189, 248, 0.45);
            color: #38bdf8;
        }

        .btn-doc-remove {
            background: rgba(239, 68, 68, 0.15);
            border: 1px solid rgba(239, 68, 68, 0.4);
            color: #f87171;
            border-radius: 6px;
            padding: 4px 8px;
            font-size: 12px;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: all 0.15s;
            height: 29px;
            box-sizing: border-box;
        }
        .btn-doc-remove:hover {
            background: #dc2626;
            color: #ffffff;
            border-color: #ef4444;
        }

        /* Master Document Upload Zone */
        .master-upload-strip {
            background: #071324;
            border: 1px dashed rgba(56, 189, 248, 0.4);
            border-radius: 7px;
            padding: 7px 12px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
            flex-shrink: 0;
        }

        .master-upload-strip .info {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 12px;
            color: #cbd5e1;
        }

        /* Action Footer Bar */
        .pref-action-bar {
            background: #091a33;
            border-top: 1px solid #16325c;
            padding: 8px 16px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-shrink: 0;
            box-sizing: border-box;
        }

        .live-config-summary {
            font-size: 12px;
            color: #94a3b8;
            display: flex;
            align-items: center;
            gap: 7px;
        }

        .live-config-summary strong {
            color: #38bdf8;
        }

        .btn-save-pref {
            background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
            color: #ffffff;
            border: none;
            padding: 7px 20px;
            border-radius: 7px;
            font-size: 12.5px;
            font-weight: 700;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            box-shadow: 0 2px 8px rgba(37, 99, 235, 0.35);
            transition: all 0.15s ease;
        }
        .btn-save-pref:hover:not(:disabled) {
            background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);
            transform: translateY(-1px);
        }
        .btn-save-pref:disabled {
            opacity: 0.5;
            cursor: not-allowed;
            filter: grayscale(40%);
        }

        .btn-reset-pref {
            background: transparent;
            color: #94a3b8;
            border: 1px solid #16325c;
            padding: 7px 14px;
            border-radius: 7px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            text-decoration: none;
            transition: all 0.15s;
        }
        .btn-reset-pref:hover {
            color: #ffffff;
            border-color: #38bdf8;
        }
    </style>
</head>
<body>

<div class="pref-page-container">

    <!-- Top Header & Breadcrumb -->
    <div class="pref-header-row">
        <div class="pref-header-title">
            <a href="${createLink(uri: '/dashboard')}" class="subpage-back-arrow-btn" title="Back to Dashboard">
                <i class="bi bi-arrow-left"></i>
            </a>
            <div class="pref-gear-icon">
                <i class="bi bi-sliders"></i>
            </div>
            <div>
                <h1 style="font-size: 18px; font-weight: 800; color: #ffffff; margin: 0; line-height: 1.2;">Lender Preferences</h1>
                <p style="font-size: 11.5px; color: #94a3b8; margin: 2px 0 0;">Unified master configuration for loan terms, rates, payment methods &amp; statutory borrower documents</p>
            </div>
        </div>

        <div class="pref-breadcrumb">
            <a href="${createLink(uri: '/dashboard')}"><i class="bi bi-house-door-fill"></i> Dashboard</a>
            <span>&gt;</span>
            <span class="active">Lender Preferences</span>
        </div>
    </div>

    <!-- Top Summary Strip (5 metric badges) -->
    <div class="pref-summary-strip">
        <div class="summary-metric-card">
            <div class="summary-metric-icon">
                <i class="bi bi-shop"></i>
            </div>
            <div class="summary-metric-info">
                <div class="summary-metric-label">Lender Profile</div>
                <div class="summary-metric-value" title="${company?.companyName ?: (user?.fullName ?: 'Apex Money Lending Services')}">
                    ${company?.companyName ?: (user?.fullName ?: 'Apex Money Lending Services')}
                </div>
            </div>
        </div>

        <div class="summary-metric-card">
            <div class="summary-metric-icon">
                <i class="bi bi-cash-coin"></i>
            </div>
            <div class="summary-metric-info">
                <div class="summary-metric-label">Loan Range</div>
                <div class="summary-metric-value">
                    ₹ <span id="summaryMinText">${preference?.minLoanAmount ? new java.text.DecimalFormat('#,##,##0').format(preference.minLoanAmount) : '10,000'}</span> – ₹ <span id="summaryMaxText">${preference?.maxLoanAmount ? new java.text.DecimalFormat('#,##,##0').format(preference.maxLoanAmount) : '10,00000'}</span>
                </div>
            </div>
        </div>

        <div class="summary-metric-card">
            <div class="summary-metric-icon">
                <i class="bi bi-percent"></i>
            </div>
            <div class="summary-metric-info">
                <div class="summary-metric-label">Interest &amp; Cycle</div>
                <div class="summary-metric-value">
                    <span id="summaryRateText">${preference?.interestRate ? String.format('%.2f', preference.interestRate) : '18.00'}%</span> • <span id="summaryCycleText">${preference?.interestCycle?.capitalize() ?: 'Monthly'}</span>
                </div>
            </div>
        </div>

        <div class="summary-metric-card">
            <div class="summary-metric-icon">
                <i class="bi bi-calendar-check"></i>
            </div>
            <div class="summary-metric-info">
                <div class="summary-metric-label">Repayment &amp; Grace</div>
                <div class="summary-metric-value">
                    <span id="summaryRepayText">${preference?.repaymentFrequency ? preference.repaymentFrequency.capitalize() : 'Weekly'}</span> (${preference?.gracePeriodDays != null ? preference.gracePeriodDays : 7}D Grace)
                </div>
            </div>
        </div>

        <div class="summary-metric-card">
            <div class="summary-metric-icon">
                <i class="bi bi-file-earmark-check-fill"></i>
            </div>
            <div class="summary-metric-info">
                <div class="summary-metric-label">Document Mandate</div>
                <div class="summary-metric-value">
                    <span id="summaryDocsCount">${preference?.requiredDocumentsCount ?: 9}</span> / 12 Required
                </div>
            </div>
        </div>
    </div>

    <!-- Prerequisite Alert Notice (Profile and Bank Account Mandatory Check) -->
    <g:if test="${!prerequisitesMet}">
        <div class="prereq-alert-banner">
            <div class="prereq-alert-left">
                <div class="prereq-alert-icon">
                    <i class="bi bi-exclamation-triangle-fill"></i>
                </div>
                <div>
                    <h4 style="margin: 0; font-size: 13px; font-weight: 700; color: #fef08a;">
                        Prerequisites Required: Please Complete Profile &amp; Bank Account First
                    </h4>
                    <p style="margin: 2px 0 0; font-size: 11.5px; color: #fde047; opacity: 0.95;">
                        To activate lending preferences on the network, statutory KYC profile details and a verified settlement bank account must be completed.
                    </p>
                </div>
            </div>
            <div class="prereq-alert-actions">
                <g:if test="${profileIncomplete}">
                    <a href="${createLink(controller: 'user', action: 'profile')}" class="btn-prereq-action warning" title="Complete KYC Profile">
                        <i class="bi bi-person-badge-fill"></i> 1. Complete Profile &rarr;
                    </a>
                </g:if>
                <g:else>
                    <span class="prereq-badge-complete"><i class="bi bi-check-circle-fill"></i> Profile Ready</span>
                </g:else>

                <g:if test="${bankIncomplete}">
                    <a href="${createLink(controller: 'user', action: 'bankDetails')}" class="btn-prereq-action info" title="Add Settlement Bank Account">
                        <i class="bi bi-bank2"></i> 2. Link Bank Account &rarr;
                    </a>
                </g:if>
                <g:else>
                    <span class="prereq-badge-complete"><i class="bi bi-check-circle-fill"></i> Bank Linked</span>
                </g:else>
            </div>
        </div>
    </g:if>

    <!-- ONE MASTER BOX (Mentor's single-card unified layout for all lending terms & documents) -->
    <form action="${createLink(controller: 'user', action: 'saveLenderPreferences')}" method="POST" id="lenderPrefForm" style="flex: 1; min-height: 0; display: flex; flex-direction: column; overflow: hidden;" onsubmit="return validateBeforeSubmit();">

        <div class="pref-master-card">
            
            <!-- Master Box Header -->
            <div class="pref-master-header">
                <h3 class="pref-master-title">
                    <i class="bi bi-shield-check text-primary"></i> Master Lending Terms &amp; Statutory Document Mandate
                </h3>
                <div class="pref-master-meta">
                    <span class="badge-live-engine"><i class="bi bi-shield-check"></i> Statutory Rules Engine</span>
                    <span class="badge-status-pill ready" id="headerEngineStatus">
                        <i class="bi bi-check-circle-fill"></i> <span id="headerUploadStatusText">${preference?.requiredDocumentsCount ?: 9} Documents Mandated</span>
                    </span>
                </div>
            </div>

            <!-- Master Box Body (2-Column Grid inside the single card) -->
            <div class="pref-master-body">
                
                <!-- LEFT COLUMN: Financial Terms, Loan Range, Rates, Repayment & Penalty -->
                <div class="pref-left-pane">
                    
                    <!-- 1. Loan Amount Range (Min & Max in SAME LINE) -->
                    <div class="pref-section-title">
                        <i class="bi bi-cash-stack"></i> 1. Loan Amount Limits (Min &amp; Max)
                    </div>
                    <div class="pref-dual-row">
                        <div class="pref-field-group">
                            <label>Minimum Loan Amount <span class="req">*</span></label>
                            <div class="input-wrap-rupee">
                                <span class="sym-rupee">₹</span>
                                <input type="number" step="1000" min="1000" id="minLoanAmount" name="minLoanAmount" value="${preference?.minLoanAmount ? String.format('%.0f', preference.minLoanAmount) : '10000'}" class="pref-input" oninput="updateReadouts();" required/>
                            </div>
                        </div>
                        <div class="pref-field-group">
                            <label>Maximum Loan Amount <span class="req">*</span></label>
                            <div class="input-wrap-rupee">
                                <span class="sym-rupee">₹</span>
                                <input type="number" step="10000" min="5000" id="maxLoanAmount" name="maxLoanAmount" value="${preference?.maxLoanAmount ? String.format('%.0f', preference.maxLoanAmount) : '1000000'}" class="pref-input" oninput="updateReadouts();" required/>
                            </div>
                        </div>
                    </div>

                    <!-- 2. Interest Rate & Cycle (Daily / Weekly / Monthly) -->
                    <div class="pref-section-title">
                        <i class="bi bi-percent"></i> 2. Interest Rate &amp; Calculation Cycle
                    </div>
                    <div class="pref-dual-row">
                        <div class="pref-field-group">
                            <label>Interest Rate (% p.a.) <span class="req">*</span></label>
                            <div class="input-wrap-suffix">
                                <input type="number" step="0.25" min="1" max="100" id="interestRate" name="interestRate" value="${preference?.interestRate ?: 18.00}" class="pref-input" oninput="updateReadouts();" required/>
                                <span class="suffix">% p.a.</span>
                            </div>
                        </div>
                        <div class="pref-field-group">
                            <label>Interest Calculation Cycle <span class="req">*</span></label>
                            <div class="cycle-pills-bar">
                                <label class="cycle-pill-opt ${preference?.interestCycle == 'DAILY' ? 'active' : ''}" onclick="selectCycle('DAILY', this);">
                                    <input type="radio" name="interestCycle" value="DAILY" ${preference?.interestCycle == 'DAILY' ? 'checked' : ''}/>
                                    <span>Daily</span>
                                </label>
                                <label class="cycle-pill-opt ${preference?.interestCycle == 'WEEKLY' ? 'active' : ''}" onclick="selectCycle('WEEKLY', this);">
                                    <input type="radio" name="interestCycle" value="WEEKLY" ${preference?.interestCycle == 'WEEKLY' ? 'checked' : ''}/>
                                    <span>Weekly</span>
                                </label>
                                <label class="cycle-pill-opt ${preference?.interestCycle == 'MONTHLY' || !preference?.interestCycle ? 'active' : ''}" onclick="selectCycle('MONTHLY', this);">
                                    <input type="radio" name="interestCycle" value="MONTHLY" ${preference?.interestCycle == 'MONTHLY' || !preference?.interestCycle ? 'checked' : ''}/>
                                    <span>Monthly</span>
                                </label>
                            </div>
                        </div>
                    </div>

                    <div class="pref-dual-row">
                        <div class="pref-field-group">
                            <label>Interest Computation Type</label>
                            <select name="interestType" class="pref-select">
                                <option value="REDUCING_BALANCE" ${preference?.interestType == 'REDUCING_BALANCE' || !preference?.interestType ? 'selected' : ''}>Reducing Balance (Diminishing)</option>
                                <option value="FLAT_RATE" ${preference?.interestType == 'FLAT_RATE' ? 'selected' : ''}>Flat Rate (Fixed Interest)</option>
                            </select>
                        </div>
                        <div class="pref-field-group">
                            <label>Processing Fee (Optional)</label>
                            <div class="input-wrap-suffix">
                                <input type="number" step="0.25" min="0" max="20" name="processingFee" value="${preference?.processingFee != null ? preference.processingFee : 2.00}" class="pref-input"/>
                                <span class="suffix">%</span>
                            </div>
                        </div>
                    </div>

                    <!-- 3. Repayment Schedule & Grace Period -->
                    <div class="pref-section-title">
                        <i class="bi bi-calendar2-range"></i> 3. Repayment Schedule &amp; Grace Period
                    </div>
                    <div class="pref-dual-row">
                        <div class="pref-field-group">
                            <label>Repayment Frequency <span class="req">*</span></label>
                            <select name="repaymentFrequency" id="repaymentFrequency" class="pref-select" onchange="updateReadouts();">
                                <option value="DAILY" ${preference?.repaymentFrequency == 'DAILY' ? 'selected' : ''}>Daily Installment</option>
                                <option value="WEEKLY" ${preference?.repaymentFrequency == 'WEEKLY' || !preference?.repaymentFrequency ? 'selected' : ''}>Weekly Installment</option>
                                <option value="MONTHLY" ${preference?.repaymentFrequency == 'MONTHLY' ? 'selected' : ''}>Monthly Installment (EMI)</option>
                            </select>
                        </div>
                        <div class="pref-field-group">
                            <label>Repayment Grace Period <span class="req">*</span></label>
                            <div class="input-wrap-suffix">
                                <input type="number" min="0" max="90" id="gracePeriodDays" name="gracePeriodDays" value="${preference?.gracePeriodDays != null ? preference.gracePeriodDays : 7}" class="pref-input" oninput="updateReadouts();" required/>
                                <span class="suffix">Days</span>
                            </div>
                        </div>
                    </div>

                    <div class="pref-dual-row">
                        <div class="pref-field-group">
                            <label>Min Tenure</label>
                            <select name="minTenureMonths" class="pref-select">
                                <option value="1" ${preference?.minTenureMonths == 1 ? 'selected' : ''}>1 Month</option>
                                <option value="3" ${preference?.minTenureMonths == 3 ? 'selected' : ''}>3 Months</option>
                                <option value="6" ${preference?.minTenureMonths == 6 ? 'selected' : ''}>6 Months</option>
                                <option value="12" ${preference?.minTenureMonths == 12 ? 'selected' : ''}>12 Months</option>
                            </select>
                        </div>
                        <div class="pref-field-group">
                            <label>Max Tenure</label>
                            <select name="maxTenureMonths" class="pref-select">
                                <option value="12" ${preference?.maxTenureMonths == 12 ? 'selected' : ''}>12 Months</option>
                                <option value="24" ${preference?.maxTenureMonths == 24 || !preference?.maxTenureMonths ? 'selected' : ''}>24 Months</option>
                                <option value="36" ${preference?.maxTenureMonths == 36 ? 'selected' : ''}>36 Months</option>
                                <option value="60" ${preference?.maxTenureMonths == 60 ? 'selected' : ''}>60 Months</option>
                            </select>
                        </div>
                    </div>

                    <!-- 4. Penalty Details & Overdue Policy (Moved to #4 as requested) -->
                    <div class="pref-section-title">
                        <i class="bi bi-shield-slash"></i> 4. Penalty &amp; Overdue Policy
                    </div>
                    <div class="pref-dual-row">
                        <div class="pref-field-group">
                            <label>Penalty Type <span class="req">*</span></label>
                            <select name="penaltyType" id="penaltyTypeSelect" class="pref-select" onchange="onPenaltyTypeChange(this.value);">
                                <option value="PERCENTAGE" ${(preference?.penaltyType == 'PERCENTAGE' || !preference?.penaltyType) ? 'selected' : ''}>Percentage (%)</option>
                                <option value="FIXED" ${preference?.penaltyType == 'FIXED' ? 'selected' : ''}>Fixed Amount (₹)</option>
                            </select>
                        </div>
                        <div class="pref-field-group">
                            <label>Penalty Cycle <span class="req">*</span></label>
                            <div class="cycle-pills-bar">
                                <label class="cycle-pill-opt ${preference?.penaltyCycle == 'DAILY' ? 'active' : ''}">
                                    <input type="radio" name="penaltyCycle" value="DAILY" ${preference?.penaltyCycle == 'DAILY' ? 'checked' : ''} onchange="onPenaltyCycleChange(this.value);"/>
                                    <span>Daily</span>
                                </label>
                                <label class="cycle-pill-opt ${preference?.penaltyCycle == 'WEEKLY' ? 'active' : ''}">
                                    <input type="radio" name="penaltyCycle" value="WEEKLY" ${preference?.penaltyCycle == 'WEEKLY' ? 'checked' : ''} onchange="onPenaltyCycleChange(this.value);"/>
                                    <span>Weekly</span>
                                </label>
                                <label class="cycle-pill-opt ${(preference?.penaltyCycle == 'MONTHLY' || !preference?.penaltyCycle) ? 'active' : ''}">
                                    <input type="radio" name="penaltyCycle" value="MONTHLY" ${(preference?.penaltyCycle == 'MONTHLY' || !preference?.penaltyCycle) ? 'checked' : ''} onchange="onPenaltyCycleChange(this.value);"/>
                                    <span>Monthly</span>
                                </label>
                            </div>
                        </div>
                    </div>

                    <div class="pref-dual-row">
                        <!-- Penalty Rate / Value Input -->
                        <div class="pref-field-group" id="groupPenaltyPercentage" style="${preference?.penaltyType == 'FIXED' ? 'display: none;' : 'display: flex;'}">
                            <label>Late Penalty Rate (%)</label>
                            <div class="input-wrap-suffix">
                                <input type="number" step="0.25" min="0" max="25" name="latePaymentCharge" id="inpLatePaymentCharge" value="${preference?.latePaymentCharge != null ? preference.latePaymentCharge : 1.00}" class="pref-input"/>
                                <span class="suffix" id="lblPenaltyCycleText">% / ${preference?.penaltyCycle ? preference.penaltyCycle.toLowerCase().capitalize() : 'Month'}</span>
                            </div>
                        </div>
                        <div class="pref-field-group" id="groupPenaltyFixed" style="${preference?.penaltyType == 'FIXED' ? 'display: flex;' : 'display: none;'}">
                            <label>Late Penalty Amount (₹)</label>
                            <div class="input-wrap-rupee">
                                <span class="sym-rupee">₹</span>
                                <input type="number" step="50" min="0" max="100000" name="penaltyFixedAmount" id="inpPenaltyFixedAmount" value="${preference?.penaltyFixedAmount != null ? preference.penaltyFixedAmount : 250}" class="pref-input"/>
                            </div>
                        </div>

                        <!-- Penalty Terms / Notice Details -->
                        <div class="pref-field-group">
                            <label>Penalty Terms / Notice Details</label>
                            <input type="text" name="penaltyDetails" id="inpPenaltyDetails" value="${preference?.penaltyDetails ?: '1.0% overdue fee after grace period with statutory notice'}" class="pref-input" placeholder="e.g. Overdue fee charged after grace period"/>
                        </div>
                    </div>

                    <!-- 5. Payment & Security Settlement Methods -->
                    <div class="pref-section-title">
                        <i class="bi bi-credit-card-2-front"></i> 5. Payment &amp; Security Methods
                    </div>
                    <div class="payment-methods-grid">
                        <label class="pay-method-card ${preference?.allowBankTransfer != false ? 'active' : ''}">
                            <input type="checkbox" name="allowBankTransfer" ${preference?.allowBankTransfer != false ? 'checked' : ''} onchange="togglePayCard(this);"/>
                            <div class="text">
                                <span>Bank Transfer / UPI</span>
                                <small>NEFT / RTGS / IMPS / UPI Direct</small>
                            </div>
                        </label>

                        <label class="pay-method-card ${preference?.allowDocBased != false ? 'active' : ''}">
                            <input type="checkbox" name="allowDocBased" ${preference?.allowDocBased != false ? 'checked' : ''} onchange="togglePayCard(this);"/>
                            <div class="text">
                                <span>Document-Based Security</span>
                                <small>MOD / Title Deed / Pro-Note</small>
                            </div>
                        </label>

                        <label class="pay-method-card ${preference?.allowCash != false ? 'active' : ''}">
                            <input type="checkbox" name="allowCash" ${preference?.allowCash != false ? 'checked' : ''} onchange="togglePayCard(this);"/>
                            <div class="text">
                                <span>Cash Counter Payment</span>
                                <small>Physical counter collection</small>
                            </div>
                        </label>

                        <label class="pay-method-card ${preference?.allowCheque ? 'active' : ''}">
                            <input type="checkbox" name="allowCheque" ${preference?.allowCheque ? 'checked' : ''} onchange="togglePayCard(this);"/>
                            <div class="text">
                                <span>Cheque (PDC / CTS-2010)</span>
                                <small>Signed clearing cheques</small>
                            </div>
                        </label>
                    </div>

                </div>

                <!-- RIGHT COLUMN: Statutory Documents Grid & Real-Time Verification Engine -->
                <div class="pref-right-pane">
                    
                    <div style="display: flex; align-items: center; justify-content: space-between; border-bottom: 1px dashed rgba(22, 50, 92, 0.8); padding-bottom: 5px;">
                        <div style="font-size: 12.5px; font-weight: 700; color: #60a5fa; text-transform: uppercase; letter-spacing: 0.5px; display: flex; align-items: center; gap: 6px;">
                            <i class="bi bi-file-earmark-lock2-fill"></i> Statutory &amp; Security Documents for Loan
                        </div>
                        <span id="activeDocsBadge" style="background: rgba(37, 99, 235, 0.2); border: 1px solid rgba(56, 189, 248, 0.4); color: #38bdf8; font-size: 11px; font-weight: 700; padding: 2px 8px; border-radius: 5px;">
                            <span id="mandatedDocCount">${preference?.requiredDocumentsCount ?: 9}</span> / 12 Mandated
                        </span>
                    </div>

                    <!-- Document Items List (Scrollable inside the right pane) -->
                    <div class="doc-list-scroll" id="docListScroll">
                        
                        <!-- 1. Aadhaar Card -->
                        <div class="doc-item-row ${preference?.reqDocAadhaar != false ? 'is-active' : 'is-optional'}" id="row_reqDocAadhaar" onclick="toggleDocRow('chk_reqDocAadhaar', event);">
                            <div class="doc-item-left">
                                <input type="checkbox" name="reqDocAadhaar" id="chk_reqDocAadhaar" ${preference?.reqDocAadhaar != false ? 'checked' : ''} onchange="handleDocToggle(this, 'row_reqDocAadhaar', 'reqDocAadhaar');"/>
                                <div style="min-width: 0;">
                                    <div class="doc-meta-title">Aadhaar Card (UIDAI)</div>
                                    <div class="doc-meta-sub">Mandatory 12-Digit Biometric Proof • Verified Format</div>
                                </div>
                            </div>
                            <div class="doc-item-right">
                                <span class="doc-status-badge ${preference?.reqDocAadhaar != false ? 'mandated' : 'optional'}" id="badge_reqDocAadhaar">
                                    <g:if test="${preference?.reqDocAadhaar != false}"><i class="bi bi-check-circle-fill"></i> Required</g:if>
                                    <g:else><i class="bi bi-dash-circle"></i> Optional</g:else>
                                </span>
                            </div>
                        </div>

                        <!-- 2. PAN Card -->
                        <div class="doc-item-row ${preference?.reqDocPan != false ? 'is-active' : 'is-optional'}" id="row_reqDocPan" onclick="toggleDocRow('chk_reqDocPan', event);">
                            <div class="doc-item-left">
                                <input type="checkbox" name="reqDocPan" id="chk_reqDocPan" ${preference?.reqDocPan != false ? 'checked' : ''} onchange="handleDocToggle(this, 'row_reqDocPan', 'reqDocPan');"/>
                                <div style="min-width: 0;">
                                    <div class="doc-meta-title">PAN Card (Income Tax)</div>
                                    <div class="doc-meta-sub">Mandatory 10-Character Tax ID • [A-Z]{5}[0-9]{4}[A-Z]</div>
                                </div>
                            </div>
                            <div class="doc-item-right">
                                <span class="doc-status-badge ${preference?.reqDocPan != false ? 'mandated' : 'optional'}" id="badge_reqDocPan">
                                    <g:if test="${preference?.reqDocPan != false}"><i class="bi bi-check-circle-fill"></i> Required</g:if>
                                    <g:else><i class="bi bi-dash-circle"></i> Optional</g:else>
                                </span>
                            </div>
                        </div>

                        <!-- 3. 2 Passport Size Photos -->
                        <div class="doc-item-row ${preference?.reqDocPhotos != false ? 'is-active' : 'is-optional'}" id="row_reqDocPhotos" onclick="toggleDocRow('chk_reqDocPhotos', event);">
                            <div class="doc-item-left">
                                <input type="checkbox" name="reqDocPhotos" id="chk_reqDocPhotos" ${preference?.reqDocPhotos != false ? 'checked' : ''} onchange="handleDocToggle(this, 'row_reqDocPhotos', 'reqDocPhotos');"/>
                                <div style="min-width: 0;">
                                    <div class="doc-meta-title">2 Passport Size Photos</div>
                                    <div class="doc-meta-sub">Recent Color Photographs (Borrower &amp; Co-Obligant)</div>
                                </div>
                            </div>
                            <div class="doc-item-right">
                                <span class="doc-status-badge ${preference?.reqDocPhotos != false ? 'mandated' : 'optional'}" id="badge_reqDocPhotos">
                                    <g:if test="${preference?.reqDocPhotos != false}"><i class="bi bi-check-circle-fill"></i> Required</g:if>
                                    <g:else><i class="bi bi-dash-circle"></i> Optional</g:else>
                                </span>
                            </div>
                        </div>

                        <!-- 4. Smart Card / Ration Card -->
                        <div class="doc-item-row ${preference?.reqDocSmartCard != false ? 'is-active' : 'is-optional'}" id="row_reqDocSmartCard" onclick="toggleDocRow('chk_reqDocSmartCard', event);">
                            <div class="doc-item-left">
                                <input type="checkbox" name="reqDocSmartCard" id="chk_reqDocSmartCard" ${preference?.reqDocSmartCard != false ? 'checked' : ''} onchange="handleDocToggle(this, 'row_reqDocSmartCard', 'reqDocSmartCard');"/>
                                <div style="min-width: 0;">
                                    <div class="doc-meta-title">Smart Card / Ration Card</div>
                                    <div class="doc-meta-sub">Tamil Nadu Digital Family Card • Residential Validation</div>
                                </div>
                            </div>
                            <div class="doc-item-right">
                                <span class="doc-status-badge ${preference?.reqDocSmartCard != false ? 'mandated' : 'optional'}" id="badge_reqDocSmartCard">
                                    <g:if test="${preference?.reqDocSmartCard != false}"><i class="bi bi-check-circle-fill"></i> Required</g:if>
                                    <g:else><i class="bi bi-dash-circle"></i> Optional</g:else>
                                </span>
                            </div>
                        </div>

                        <!-- 5. Signed Cheque Leaf (CTS-2010) -->
                        <div class="doc-item-row ${preference?.reqDocChequeLeaf != false ? 'is-active' : 'is-optional'}" id="row_reqDocChequeLeaf" onclick="toggleDocRow('chk_reqDocChequeLeaf', event);">
                            <div class="doc-item-left">
                                <input type="checkbox" name="reqDocChequeLeaf" id="chk_reqDocChequeLeaf" ${preference?.reqDocChequeLeaf != false ? 'checked' : ''} onchange="handleDocToggle(this, 'row_reqDocChequeLeaf', 'reqDocChequeLeaf');"/>
                                <div style="min-width: 0;">
                                    <div class="doc-meta-title">Signed Security Cheque Leaf</div>
                                    <div class="doc-meta-sub">CTS-2010 Bank Cheques with 6-Digit Cheque &amp; MICR Code</div>
                                </div>
                            </div>
                            <div class="doc-item-right">
                                <span class="doc-status-badge ${preference?.reqDocChequeLeaf != false ? 'mandated' : 'optional'}" id="badge_reqDocChequeLeaf">
                                    <g:if test="${preference?.reqDocChequeLeaf != false}"><i class="bi bi-check-circle-fill"></i> Required</g:if>
                                    <g:else><i class="bi bi-dash-circle"></i> Optional</g:else>
                                </span>
                            </div>
                        </div>

                        <!-- 6. Promissory Note (Pro-Note) -->
                        <div class="doc-item-row ${preference?.reqDocPromissoryNote != false ? 'is-active' : 'is-optional'}" id="row_reqDocPromissoryNote" onclick="toggleDocRow('chk_reqDocPromissoryNote', event);">
                            <div class="doc-item-left">
                                <input type="checkbox" name="reqDocPromissoryNote" id="chk_reqDocPromissoryNote" ${preference?.reqDocPromissoryNote != false ? 'checked' : ''} onchange="handleDocToggle(this, 'row_reqDocPromissoryNote', 'reqDocPromissoryNote');"/>
                                <div style="min-width: 0;">
                                    <div class="doc-meta-title">Promissory Note (Pro-Note)</div>
                                    <div class="doc-meta-sub">Demand Note with ₹1 Revenue Stamp • NI Act Sec 4 Compliant</div>
                                </div>
                            </div>
                            <div class="doc-item-right">
                                <span class="doc-status-badge ${preference?.reqDocPromissoryNote != false ? 'mandated' : 'optional'}" id="badge_reqDocPromissoryNote">
                                    <g:if test="${preference?.reqDocPromissoryNote != false}"><i class="bi bi-check-circle-fill"></i> Required</g:if>
                                    <g:else><i class="bi bi-dash-circle"></i> Optional</g:else>
                                </span>
                            </div>
                        </div>

                        <!-- 7. ₹500 Pathiram (Document / Agreement Deed) -->
                        <div class="doc-item-row ${preference?.reqDocStampPaper500 != false ? 'is-active' : 'is-optional'}" id="row_reqDocStampPaper500" onclick="toggleDocRow('chk_reqDocStampPaper500', event);">
                            <div class="doc-item-left">
                                <input type="checkbox" name="reqDocStampPaper500" id="chk_reqDocStampPaper500" ${preference?.reqDocStampPaper500 != false ? 'checked' : ''} onchange="handleDocToggle(this, 'row_reqDocStampPaper500', 'reqDocStampPaper500');"/>
                                <div style="min-width: 0;">
                                    <div class="doc-meta-title">₹500 Pathiram (Agreement Deed)</div>
                                    <div class="doc-meta-sub">Tamil Nadu ₹500 Non-Judicial Stamp Paper Loan Deed</div>
                                </div>
                            </div>
                            <div class="doc-item-right">
                                <span class="doc-status-badge ${preference?.reqDocStampPaper500 != false ? 'mandated' : 'optional'}" id="badge_reqDocStampPaper500">
                                    <g:if test="${preference?.reqDocStampPaper500 != false}"><i class="bi bi-check-circle-fill"></i> Required</g:if>
                                    <g:else><i class="bi bi-dash-circle"></i> Optional</g:else>
                                </span>
                            </div>
                        </div>

                        <!-- 8. Income Certificate / Proof -->
                        <div class="doc-item-row ${preference?.reqDocIncome != false ? 'is-active' : 'is-optional'}" id="row_reqDocIncome" onclick="toggleDocRow('chk_reqDocIncome', event);">
                            <div class="doc-item-left">
                                <input type="checkbox" name="reqDocIncome" id="chk_reqDocIncome" ${preference?.reqDocIncome != false ? 'checked' : ''} onchange="handleDocToggle(this, 'row_reqDocIncome', 'reqDocIncome');"/>
                                <div style="min-width: 0;">
                                    <div class="doc-meta-title">Income Certificate / Proof</div>
                                    <div class="doc-meta-sub">Salary Slips, ITR Acknowledgement or Official Income Certificate</div>
                                </div>
                            </div>
                            <div class="doc-item-right">
                                <span class="doc-status-badge ${preference?.reqDocIncome != false ? 'mandated' : 'optional'}" id="badge_reqDocIncome">
                                    <g:if test="${preference?.reqDocIncome != false}"><i class="bi bi-check-circle-fill"></i> Required</g:if>
                                    <g:else><i class="bi bi-dash-circle"></i> Optional</g:else>
                                </span>
                            </div>
                        </div>

                        <!-- 9. Collateral / Property Documents (MOD / Title Deed) -->
                        <div class="doc-item-row ${preference?.reqDocCollateral ? 'is-active' : 'is-optional'}" id="row_reqDocCollateral" onclick="toggleDocRow('chk_reqDocCollateral', event);">
                            <div class="doc-item-left">
                                <input type="checkbox" name="reqDocCollateral" id="chk_reqDocCollateral" ${preference?.reqDocCollateral ? 'checked' : ''} onchange="handleDocToggle(this, 'row_reqDocCollateral', 'reqDocCollateral');"/>
                                <div style="min-width: 0;">
                                    <div class="doc-meta-title">Collateral Document (Property / MOD)</div>
                                    <div class="doc-meta-sub">Original Title Deed, Patta / Chitta, EC, Sale Deed &amp; MOD</div>
                                </div>
                            </div>
                            <div class="doc-item-right">
                                <span class="doc-status-badge ${preference?.reqDocCollateral ? 'mandated' : 'optional'}" id="badge_reqDocCollateral">
                                    <g:if test="${preference?.reqDocCollateral}"><i class="bi bi-check-circle-fill"></i> Required</g:if>
                                    <g:else><i class="bi bi-dash-circle"></i> Optional</g:else>
                                </span>
                            </div>
                        </div>

                        <!-- 10. 6 Months Bank Statement -->
                        <div class="doc-item-row ${preference?.reqDocBankStatement != false ? 'is-active' : 'is-optional'}" id="row_reqDocBankStatement" onclick="toggleDocRow('chk_reqDocBankStatement', event);">
                            <div class="doc-item-left">
                                <input type="checkbox" name="reqDocBankStatement" id="chk_reqDocBankStatement" ${preference?.reqDocBankStatement != false ? 'checked' : ''} onchange="handleDocToggle(this, 'row_reqDocBankStatement', 'reqDocBankStatement');"/>
                                <div style="min-width: 0;">
                                    <div class="doc-meta-title">6 Months Bank Statement</div>
                                    <div class="doc-meta-sub">Operating Bank Account Statement with Official Stamp / e-Passbook</div>
                                </div>
                            </div>
                            <div class="doc-item-right">
                                <span class="doc-status-badge ${preference?.reqDocBankStatement != false ? 'mandated' : 'optional'}" id="badge_reqDocBankStatement">
                                    <g:if test="${preference?.reqDocBankStatement != false}"><i class="bi bi-check-circle-fill"></i> Required</g:if>
                                    <g:else><i class="bi bi-dash-circle"></i> Optional</g:else>
                                </span>
                            </div>
                        </div>

                        <!-- 11. Voter ID / EPIC Card -->
                        <div class="doc-item-row ${preference?.reqDocVoterId ? 'is-active' : 'is-optional'}" id="row_reqDocVoterId" onclick="toggleDocRow('chk_reqDocVoterId', event);">
                            <div class="doc-item-left">
                                <input type="checkbox" name="reqDocVoterId" id="chk_reqDocVoterId" ${preference?.reqDocVoterId ? 'checked' : ''} onchange="handleDocToggle(this, 'row_reqDocVoterId', 'reqDocVoterId');"/>
                                <div style="min-width: 0;">
                                    <div class="doc-meta-title">Voter ID / EPIC Card</div>
                                    <div class="doc-meta-sub">Election Commission ID • Standard 3-Letter + 7-Digit Format</div>
                                </div>
                            </div>
                            <div class="doc-item-right">
                                <span class="doc-status-badge ${preference?.reqDocVoterId ? 'mandated' : 'optional'}" id="badge_reqDocVoterId">
                                    <g:if test="${preference?.reqDocVoterId}"><i class="bi bi-check-circle-fill"></i> Required</g:if>
                                    <g:else><i class="bi bi-dash-circle"></i> Optional</g:else>
                                </span>
                            </div>
                        </div>

                        <!-- 12. Driving License -->
                        <div class="doc-item-row ${preference?.reqDocDrivingLicense ? 'is-active' : 'is-optional'}" id="row_reqDocDrivingLicense" onclick="toggleDocRow('chk_reqDocDrivingLicense', event);">
                            <div class="doc-item-left">
                                <input type="checkbox" name="reqDocDrivingLicense" id="chk_reqDocDrivingLicense" ${preference?.reqDocDrivingLicense ? 'checked' : ''} onchange="handleDocToggle(this, 'row_reqDocDrivingLicense', 'reqDocDrivingLicense');"/>
                                <div style="min-width: 0;">
                                    <div class="doc-meta-title">Driving License</div>
                                    <div class="doc-meta-sub">Government RTO Driving License Card</div>
                                </div>
                            </div>
                            <div class="doc-item-right">
                                <span class="doc-status-badge ${preference?.reqDocDrivingLicense ? 'mandated' : 'optional'}" id="badge_reqDocDrivingLicense">
                                    <g:if test="${preference?.reqDocDrivingLicense}"><i class="bi bi-check-circle-fill"></i> Required</g:if>
                                    <g:else><i class="bi bi-dash-circle"></i> Optional</g:else>
                                </span>
                            </div>
                        </div>

                        <!-- 13. Guarantor / Surety KYC & Pro-Note -->
                        <div class="doc-item-row ${preference?.reqDocGuarantor ? 'is-active' : 'is-optional'}" id="row_reqDocGuarantor" onclick="toggleDocRow('chk_reqDocGuarantor', event);">
                            <div class="doc-item-left">
                                <input type="checkbox" name="reqDocGuarantor" id="chk_reqDocGuarantor" ${preference?.reqDocGuarantor ? 'checked' : ''} onchange="handleDocToggle(this, 'row_reqDocGuarantor', 'reqDocGuarantor');"/>
                                <div style="min-width: 0;">
                                    <div class="doc-meta-title">Guarantor / Surety KYC &amp; Pro-Note</div>
                                    <div class="doc-meta-sub">Co-Signer Aadhaar/PAN &amp; Separate Surety Promissory Note</div>
                                </div>
                            </div>
                            <div class="doc-item-right">
                                <span class="doc-status-badge ${preference?.reqDocGuarantor ? 'mandated' : 'optional'}" id="badge_reqDocGuarantor">
                                    <g:if test="${preference?.reqDocGuarantor}"><i class="bi bi-check-circle-fill"></i> Required</g:if>
                                    <g:else><i class="bi bi-dash-circle"></i> Optional</g:else>
                                </span>
                            </div>
                        </div>

                    </div>

                </div>

            </div>

            <!-- Master Box Action Bar -->
            <div class="pref-action-bar">
                <div class="live-config-summary">
                    <i class="bi bi-info-circle-fill text-info" style="font-size: 15px;"></i>
                    <span>Configured: <strong>₹<span id="footerMin">10,000</span> – ₹<span id="footerMax">10,00,000</span></strong> | <strong><span id="footerRate">18.00</span>%</strong> (<span id="footerCycle">Monthly</span>) | <strong id="footerDocCount">${preference?.requiredDocumentsCount ?: 9}</strong> Documents Mandated</span>
                </div>

                <div style="display: flex; align-items: center; gap: 10px;">
                    <a href="${createLink(action: 'preferences')}" class="btn-reset-pref">
                        <i class="bi bi-arrow-counterclockwise"></i> Reset
                    </a>
                    <button type="submit" class="btn-save-pref" id="btnSavePref" ${!prerequisitesMet ? 'title="Please complete profile and bank details first"' : ''}>
                        <i class="bi bi-check2-circle"></i> Save Preferences
                    </button>
                </div>
            </div>

        </div>

    </form>

</div>

<script>
var IS_PREREQ_MET = ${prerequisitesMet ? 'true' : 'false'};

function selectCycle(cycle, el) {
    document.querySelectorAll('.cycle-pill-opt').forEach(function(pill) {
        pill.classList.remove('active');
    });
    el.classList.add('active');
    var radio = el.querySelector('input[type="radio"]');
    if (radio) radio.checked = true;
    updateReadouts();
}

function togglePayCard(chk) {
    var card = chk.closest('.pay-method-card');
    if (card) {
        if (chk.checked) card.classList.add('active');
        else card.classList.remove('active');
    }
}

function toggleDocRow(chkId, e) {
    if (e.target && (e.target.tagName === 'INPUT' || e.target.type === 'checkbox')) {
        return; // Clicked directly on checkbox, let default onchange handle it
    }
    var chk = document.getElementById(chkId);
    if (chk) {
        chk.checked = !chk.checked;
        chk.dispatchEvent(new Event('change'));
    }
}

function handleDocToggle(chk, rowId, docKey) {
    var row = document.getElementById(rowId);
    if (!row) return;

    var badge = document.getElementById('badge_' + docKey);
    if (chk.checked) {
        row.classList.remove('is-optional');
        row.classList.add('is-active');
        if (badge) {
            badge.className = 'doc-status-badge mandated';
            badge.innerHTML = '<i class="bi bi-check-circle-fill"></i> Required';
        }
    } else {
        row.classList.remove('is-active');
        row.classList.add('is-optional');
        if (badge) {
            badge.className = 'doc-status-badge optional';
            badge.innerHTML = '<i class="bi bi-dash-circle"></i> Optional';
        }
    }
    updateDocCount();
}

function updateDocCount() {
    var requiredCount = 0;
    var totalDocs = 0;

    var docCheckboxes = document.querySelectorAll('#docListScroll input[type="checkbox"]');
    docCheckboxes.forEach(function(c) {
        totalDocs++;
        if (c.checked) {
            requiredCount++;
        }
    });

    var badge = document.getElementById('activeDocsBadge');
    if (badge) {
        badge.innerHTML = '<span id="mandatedDocCount">' + requiredCount + '</span> / ' + totalDocs + ' Mandated';
    }

    var summaryDocs = document.getElementById('summaryDocsCount');
    if (summaryDocs) summaryDocs.textContent = requiredCount;

    var topMandate = document.getElementById('headerUploadStatusText');
    if (topMandate) topMandate.textContent = requiredCount + ' Documents Mandated';

    var footerDoc = document.getElementById('footerDocCount');
    if (footerDoc) footerDoc.textContent = requiredCount;
}

function formatInr(val) {
    if (!val || isNaN(val)) return '0';
    return Number(val).toLocaleString('en-IN');
}

function updateReadouts() {
    var minVal = document.getElementById('minLoanAmount')?.value || 10000;
    var maxVal = document.getElementById('maxLoanAmount')?.value || 1000000;
    var rateVal = document.getElementById('interestRate')?.value || 18.00;
    var repayVal = document.getElementById('repaymentFrequency')?.value || 'Weekly';
    var graceVal = document.getElementById('gracePeriodDays')?.value || 7;

    var cycle = 'Monthly';
    var checkedCycle = document.querySelector('input[name="interestCycle"]:checked');
    if (checkedCycle) {
        cycle = checkedCycle.value.charAt(0) + checkedCycle.value.slice(1).toLowerCase();
    }

    var minFormatted = formatInr(minVal);
    var maxFormatted = formatInr(maxVal);

    // Summary strip updates
    var sMin = document.getElementById('summaryMinText');
    if (sMin) sMin.textContent = minFormatted;
    var sMax = document.getElementById('summaryMaxText');
    if (sMax) sMax.textContent = maxFormatted;
    var sRate = document.getElementById('summaryRateText');
    if (sRate) sRate.textContent = Number(rateVal).toFixed(2) + '%';
    var sCycle = document.getElementById('summaryCycleText');
    if (sCycle) sCycle.textContent = cycle;
    var sRepay = document.getElementById('summaryRepayText');
    if (sRepay) sRepay.textContent = repayVal.charAt(0) + repayVal.slice(1).toLowerCase();

    // Footer readout updates
    var fMin = document.getElementById('footerMin');
    if (fMin) fMin.textContent = minFormatted;
    var fMax = document.getElementById('footerMax');
    if (fMax) fMax.textContent = maxFormatted;
    var fRate = document.getElementById('footerRate');
    if (fRate) fRate.textContent = Number(rateVal).toFixed(2);
    var fCycle = document.getElementById('footerCycle');
    if (fCycle) fCycle.textContent = cycle;

    updateDocCount();
}

function validateBeforeSubmit() {
    if (!IS_PREREQ_MET) {
        alert('Prerequisite Notice:\n\nPlease complete your Profile Details and Bank Account Information before setting lending preferences on the network.\n\nUse the alert buttons at the top to complete these prerequisites.');
        return false;
    }

    var minVal = parseFloat(document.getElementById('minLoanAmount')?.value || 0);
    var maxVal = parseFloat(document.getElementById('maxLoanAmount')?.value || 0);
    if (minVal > maxVal) {
        alert('Invalid Loan Amount Limits: Minimum Loan Amount (₹' + minVal.toLocaleString('en-IN') + ') cannot exceed Maximum Loan Amount (₹' + maxVal.toLocaleString('en-IN') + ').');
        document.getElementById('minLoanAmount')?.focus();
        return false;
    }

    return true;
}

/* =========================================================================
   ARCHIVED BORROWER FILE UPLOAD & VALIDATION LOGIC
   (Preserved for Borrower Application & Loan Processing Workflow)
   =========================================================================
   var uploadedDocs = {};
   function triggerDocUpload(inputId) { var inp = document.getElementById(inputId); if (inp) inp.click(); }
   function handleFileUpload(input, docKey, label) { ... }
   function removeDocUpload(inputId, docKey) { ... }
   function handleMasterTemplateChange(input) { ... }
   ========================================================================= */

function onPenaltyTypeChange(type) {
    var pGroup = document.getElementById('groupPenaltyPercentage');
    var fGroup = document.getElementById('groupPenaltyFixed');
    if (type === 'FIXED') {
        if (pGroup) pGroup.style.display = 'none';
        if (fGroup) fGroup.style.display = 'flex';
    } else {
        if (pGroup) pGroup.style.display = 'flex';
        if (fGroup) fGroup.style.display = 'none';
    }
}

function onPenaltyCycleChange(cycle) {
    var cycleWord = cycle ? (cycle.charAt(0) + cycle.slice(1).toLowerCase()) : 'Month';
    var lblP = document.getElementById('lblPenaltyCycleText');
    if (lblP) lblP.textContent = '% / ' + cycleWord;

    var pills = document.querySelectorAll('input[name="penaltyCycle"]');
    pills.forEach(function(r) {
        var parent = r.closest('.cycle-pill-opt');
        if (parent) {
            if (r.checked) parent.classList.add('active');
            else parent.classList.remove('active');
        }
    });
}

// Initial readout synchronization on load
document.addEventListener('DOMContentLoaded', function() {
    updateReadouts();

    document.querySelectorAll('input[name="penaltyCycle"]').forEach(function(r) {
        r.addEventListener('change', function() {
            onPenaltyCycleChange(this.value);
        });
    });
});
</script>

</body>
</html>

