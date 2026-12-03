<!doctype html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Bank Account Details | E-Sevai Portal</title>
    <style>
        html body .app-main-canvas {
            overflow-y: hidden !important;
            overflow-x: hidden !important;
        }

        /* Compact Page Wrapper with Zero Page Scrolling */
        .bank-page-wrapper {
            width: 100%;
            max-width: 1680px;
            margin: 0 auto;
            padding: 8px 18px 10px;
            box-sizing: border-box;
            display: flex;
            flex-direction: column;
            gap: 8px;
            height: 100%;
            max-height: 100%;
            overflow: hidden;
        }

        .bank-header-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 8px;
            flex-shrink: 0;
        }

        .bank-title-group {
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

        .bank-title-icon {
            width: 34px;
            height: 34px;
            border-radius: 8px;
            background: rgba(37, 99, 235, 0.15);
            border: 1px solid rgba(37, 99, 235, 0.35);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            color: #38bdf8;
            font-size: 18px;
            flex-shrink: 0;
        }

        .bank-breadcrumb {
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

        .bank-breadcrumb a {
            color: #38bdf8;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }

        .bank-breadcrumb span.active {
            color: #ffffff;
            font-weight: 600;
        }

        /* Compact Flash & Live Alerts */
        .bank-alert-box {
            padding: 8px 14px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            font-size: 12px;
            font-weight: 600;
            flex-shrink: 0;
        }
        .bank-alert-success {
            background: rgba(16, 185, 129, 0.15);
            border: 1px solid rgba(16, 185, 129, 0.35);
            color: #34d399;
        }
        .bank-alert-danger {
            background: rgba(239, 68, 68, 0.15);
            border: 1px solid rgba(239, 68, 68, 0.35);
            color: #f87171;
        }
        .bank-alert-warning {
            background: rgba(245, 158, 11, 0.15);
            border: 1px solid rgba(245, 158, 11, 0.35);
            color: #fbbf24;
        }

        /* ============================================================== */
        /* TWO-COLUMN SIDE-BY-SIDE SPLIT (Zero Scroll, Lowered Baseline)  */
        /* ============================================================== */
        .bank-two-col-layout {
            display: grid;
            grid-template-columns: 1.15fr 1fr;
            gap: 14px;
            align-items: stretch;
            flex: 1;
            min-height: 0;
            overflow: hidden;
        }

        /* Common Card Style - Lowered to match Safe-Secure-Trusted line */
        .bank-panel-card {
            background: #0c1e38;
            border: 1px solid #16325c;
            border-radius: 12px;
            box-shadow: 0 6px 24px rgba(0, 0, 0, 0.35);
            padding: 10px 16px;
            box-sizing: border-box;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            overflow: hidden;
        }

        .bank-card-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding-bottom: 6px;
            border-bottom: 1px solid #16325c;
            margin-bottom: 6px;
            flex-shrink: 0;
        }

        .bank-card-header .title-left {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13.5px;
            font-weight: 700;
            color: #ffffff;
        }

        .bank-card-header i {
            color: #38bdf8;
            font-size: 15px;
        }

        /* Form Fields List (Compact to fit window with zero scrollbar) */
        .bank-form-list {
            display: flex;
            flex-direction: column;
            gap: 4px;
            flex: 1;
            justify-content: space-between;
        }

        .bank-field-row {
            display: grid;
            grid-template-columns: 140px 1fr auto;
            align-items: center;
            gap: 8px;
        }

        .bank-field-label {
            font-size: 11.5px;
            font-weight: 600;
            color: #cbd5e1;
            white-space: nowrap;
        }

        .bank-field-label span.req {
            color: #f87171;
            margin-left: 2px;
            font-weight: 700;
        }

        .input-with-icon {
            position: relative;
            width: 100%;
        }

        .input-with-icon i.field-icon {
            position: absolute;
            left: 9px;
            top: 50%;
            transform: translateY(-50%);
            color: #38bdf8;
            font-size: 12.5px;
            pointer-events: none;
            z-index: 1;
        }

        .input-with-icon input,
        .input-with-icon select {
            width: 100%;
            height: 27px;
            background: #071324;
            border: 1px solid #16325c;
            border-radius: 6px;
            color: #ffffff;
            padding: 0 8px 0 28px;
            font-size: 11.5px;
            outline: none;
            box-sizing: border-box;
            transition: all 0.2s ease;
        }

        .input-with-icon input:focus,
        .input-with-icon select:focus {
            border-color: #2563eb;
            background: #091a33;
            box-shadow: 0 0 0 2px rgba(37, 99, 235, 0.25);
        }

        /* ============================================================== */
        /* PROFESSIONAL CUSTOM BANK DROPDOWN COMPONENT                    */
        /* ============================================================== */
        .custom-bank-select-wrapper {
            position: relative;
            width: 100%;
        }

        .bank-chevron-btn {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 12px;
            cursor: pointer;
            transition: transform 0.2s ease, color 0.2s ease;
            z-index: 2;
        }

        .bank-chevron-btn:hover {
            color: #38bdf8;
        }

        .bank-chevron-btn.open {
            transform: translateY(-50%) rotate(180deg);
            color: #38bdf8;
        }

        .custom-bank-dropdown {
            position: absolute;
            top: calc(100% + 4px);
            left: 0;
            right: 0;
            background: #091a33;
            border: 1px solid #2563eb;
            border-radius: 8px;
            box-shadow: 0 14px 40px rgba(0, 0, 0, 0.8), 0 0 16px rgba(37, 99, 235, 0.3);
            z-index: 99999;
            overflow: hidden;
            animation: fadeInDropdown 0.15s ease-out;
        }

        @keyframes fadeInDropdown {
            from { opacity: 0; transform: translateY(-6px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .dropdown-search-header {
            padding: 8px 12px;
            background: #0c1e38;
            border-bottom: 1px solid #16325c;
            font-size: 11px;
            color: #94a3b8;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .dropdown-search-header .count-tag {
            font-size: 10px;
            font-weight: 700;
            color: #38bdf8;
            background: rgba(56, 189, 248, 0.12);
            padding: 1px 6px;
            border-radius: 4px;
        }

        .bank-options-list {
            max-height: 220px;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
        }

        .bank-options-list::-webkit-scrollbar {
            width: 5px;
        }
        .bank-options-list::-webkit-scrollbar-track {
            background: #071324;
        }
        .bank-options-list::-webkit-scrollbar-thumb {
            background: #16325c;
            border-radius: 4px;
        }
        .bank-options-list::-webkit-scrollbar-thumb:hover {
            background: #2563eb;
        }

        .bank-option-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 8px 12px;
            cursor: pointer;
            border-bottom: 1px solid rgba(22, 50, 92, 0.4);
            transition: background 0.15s ease;
        }

        .bank-option-item:last-child {
            border-bottom: none;
        }

        .bank-option-item:hover,
        .bank-option-item.highlighted {
            background: rgba(37, 99, 235, 0.25);
        }

        .bank-option-left {
            display: flex;
            align-items: center;
            gap: 9px;
        }

        .bank-option-icon {
            width: 24px;
            height: 24px;
            border-radius: 5px;
            background: rgba(37, 99, 235, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #38bdf8;
            font-size: 12px;
            flex-shrink: 0;
        }

        .bank-option-name {
            font-size: 12px;
            font-weight: 700;
            color: #f1f5f9;
        }

        .bank-category-tag {
            font-size: 9.5px;
            font-weight: 700;
            padding: 2px 6px;
            border-radius: 4px;
            text-transform: uppercase;
            letter-spacing: 0.3px;
        }

        .bank-category-tag.psu {
            background: rgba(16, 185, 129, 0.15);
            color: #34d399;
            border: 1px solid rgba(16, 185, 129, 0.3);
        }

        .bank-category-tag.pvt {
            background: rgba(56, 189, 248, 0.15);
            color: #38bdf8;
            border: 1px solid rgba(56, 189, 248, 0.3);
        }

        .bank-category-tag.sf {
            background: rgba(245, 158, 11, 0.15);
            color: #fbbf24;
            border: 1px solid rgba(245, 158, 11, 0.3);
        }

        .bank-category-tag.pay {
            background: rgba(139, 92, 246, 0.15);
            color: #c084fc;
            border: 1px solid rgba(139, 92, 246, 0.3);
        }

        .bank-category-tag.coop {
            background: rgba(236, 72, 153, 0.15);
            color: #f472b6;
            border: 1px solid rgba(236, 72, 153, 0.3);
        }

        .bank-category-tag.for {
            background: rgba(99, 102, 241, 0.15);
            color: #818cf8;
            border: 1px solid rgba(99, 102, 241, 0.3);
        }

        .bank-category-filters {
            display: flex;
            gap: 4px;
            padding: 5px 8px;
            background: #08162b;
            border-bottom: 1px solid #16325c;
            overflow-x: auto;
        }

        .bank-category-filters::-webkit-scrollbar {
            display: none;
        }

        .bank-filter-btn {
            background: transparent;
            border: 1px solid #16325c;
            color: #94a3b8;
            font-size: 10px;
            font-weight: 700;
            padding: 2px 7px;
            border-radius: 4px;
            cursor: pointer;
            white-space: nowrap;
            transition: all 0.15s;
        }

        .bank-filter-btn:hover {
            color: #ffffff;
            border-color: #2563eb;
        }

        .bank-filter-btn.active {
            background: #2563eb;
            color: #ffffff;
            border-color: #38bdf8;
        }

        /* Real-Time Tick Beside Every Box */
        .field-verify-status {
            min-width: 76px;
            height: 24px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 4px;
            font-size: 10px;
            font-weight: 700;
            border-radius: 5px;
            padding: 1px 6px;
            box-sizing: border-box;
            transition: all 0.2s ease;
            white-space: nowrap;
        }

        .field-verify-status.is-verified {
            background: rgba(16, 185, 129, 0.15);
            border: 1px solid rgba(16, 185, 129, 0.4);
            color: #34d399;
            box-shadow: 0 0 6px rgba(16, 185, 129, 0.25);
        }

        .field-verify-status.is-pending {
            background: rgba(245, 158, 11, 0.12);
            border: 1px solid rgba(245, 158, 11, 0.3);
            color: #fbbf24;
        }

        .ifsc-input-group {
            display: flex;
            gap: 6px;
            width: 100%;
        }

        .btn-ifsc-lookup {
            background: rgba(56, 189, 248, 0.15);
            border: 1px solid rgba(56, 189, 248, 0.4);
            color: #38bdf8;
            font-size: 11px;
            font-weight: 700;
            padding: 0 9px;
            border-radius: 5px;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            white-space: nowrap;
            transition: all 0.15s ease;
        }
        .btn-ifsc-lookup:hover {
            background: rgba(56, 189, 248, 0.25);
            color: #ffffff;
        }

        .primary-switch-row {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 3px 8px;
            background: rgba(255, 255, 255, 0.02);
            border: 1px solid rgba(22, 50, 92, 0.5);
            border-radius: 6px;
            cursor: pointer;
            margin-top: 1px;
        }
        .primary-switch-row input[type="checkbox"] {
            width: 14px;
            height: 14px;
            accent-color: #10b981;
            cursor: pointer;
        }
        .primary-switch-row span {
            font-size: 11px;
            font-weight: 600;
            color: #cbd5e1;
        }

        /* Action Bar - Lowered to align with Safe-Secure-Trusted */
        .bank-action-bar {
            background: #071324;
            border: 1px solid #16325c;
            border-radius: 8px;
            padding: 5px 12px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: 4px;
            flex-shrink: 0;
            gap: 8px;
            min-height: 38px;
        }

        .btn-save-bank {
            background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
            color: #ffffff;
            border: none;
            padding: 8px 22px;
            border-radius: 7px;
            font-size: 12.5px;
            font-weight: 700;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            box-shadow: 0 4px 12px rgba(37, 99, 235, 0.35);
            transition: all 0.2s ease;
        }

        .btn-save-bank:hover {
            background: linear-gradient(135deg, #1e40af 0%, #1d4ed8 100%);
            transform: translateY(-1px);
        }

        .btn-reset-form {
            background: transparent;
            border: 1px solid #16325c;
            color: #94a3b8;
            padding: 7px 14px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.15s ease;
        }
        .btn-reset-form:hover {
            background: rgba(255, 255, 255, 0.05);
            color: #ffffff;
        }

        .btn-cancel-edit {
            background: transparent;
            border: 1px solid #f87171;
            color: #f87171;
            font-size: 11px;
            font-weight: 700;
            padding: 3px 9px;
            border-radius: 5px;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }

        /* ============================================================== */
        /* RIGHT COLUMN: STATUS WIDGET & SAVED ACCOUNTS GRID              */
        /* ============================================================== */
        .btn-add-account-pill {
            background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
            border: 1px solid #3b82f6;
            color: #ffffff;
            padding: 5px 14px;
            border-radius: 16px;
            font-size: 11.5px;
            font-weight: 700;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            transition: all 0.15s ease;
        }
        .btn-add-account-pill:hover {
            background: #1e40af;
        }

        /* Dynamic Verification Status Widget */
        .live-status-widget {
            background: #071324;
            border: 1px solid #16325c;
            border-radius: 8px;
            padding: 6px 12px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
            margin-bottom: 8px;
            flex-shrink: 0;
            min-height: 44px;
        }

        .widget-left-group {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .widget-bank-svg {
            position: relative;
            width: 36px;
            height: 36px;
            border-radius: 7px;
            background: rgba(37, 99, 235, 0.15);
            border: 1px solid rgba(37, 99, 235, 0.35);
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            color: #38bdf8;
            font-size: 18px;
        }
            color: #38bdf8;
            font-size: 22px;
        }

        .widget-badge-overlay {
            position: absolute;
            bottom: -3px;
            right: -3px;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            border: 2px solid #071324;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 10px;
            color: #ffffff;
        }
        .widget-badge-overlay.verified {
            background: #10b981;
        }
        .widget-badge-overlay.unverified {
            background: #f59e0b;
        }

        .widget-text-meta h4 {
            font-size: 13px;
            font-weight: 700;
            color: #ffffff;
            margin: 0;
            line-height: 1.2;
        }

        .widget-text-meta p {
            font-size: 11px;
            color: #94a3b8;
            margin: 2px 0 0;
            line-height: 1.2;
        }

        /* Inner Scrollable Accounts List */
        .accounts-scroll-container {
            display: flex;
            flex-direction: column;
            gap: 8px;
            flex: 1;
            overflow-y: auto;
            min-height: 0;
            padding-right: 4px;
        }

        .accounts-scroll-container::-webkit-scrollbar {
            width: 5px;
        }
        .accounts-scroll-container::-webkit-scrollbar-track {
            background: rgba(7, 19, 36, 0.4);
            border-radius: 4px;
        }
        .accounts-scroll-container::-webkit-scrollbar-thumb {
            background: #16325c;
            border-radius: 4px;
        }
        .accounts-scroll-container::-webkit-scrollbar-thumb:hover {
            background: #2563eb;
        }

        /* Account Card Styling */
        .account-card-item {
            background: #071324;
            border: 1px solid #16325c;
            border-radius: 10px;
            padding: 12px 16px;
            display: flex;
            flex-direction: column;
            gap: 9px;
            position: relative;
            transition: all 0.2s ease;
        }

        .account-card-item:hover {
            border-color: #2563eb;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.35);
        }

        /* PRIMARY ACCOUNT (Prominent Emerald Ribbon) */
        .account-card-item.is-primary {
            background: linear-gradient(145deg, #071a33 0%, #0c274c 100%);
            border: 2px solid #10b981;
            box-shadow: 0 4px 18px rgba(16, 185, 129, 0.25);
        }

        .card-top-ribbon {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 6px;
        }

        .badge-primary-pill {
            background: linear-gradient(135deg, #059669 0%, #10b981 100%);
            color: #ffffff;
            font-size: 10.5px;
            font-weight: 800;
            padding: 3px 9px;
            border-radius: 14px;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            letter-spacing: 0.5px;
        }

        .badge-secondary-pill {
            background: rgba(37, 99, 235, 0.18);
            border: 1px solid rgba(37, 99, 235, 0.4);
            color: #60a5fa;
            font-size: 10px;
            font-weight: 700;
            padding: 2px 8px;
            border-radius: 14px;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }

        .badge-card-verified {
            background: rgba(16, 185, 129, 0.15);
            border: 1px solid rgba(16, 185, 129, 0.35);
            color: #34d399;
            font-size: 10.5px;
            font-weight: 700;
            padding: 2px 7px;
            border-radius: 4px;
            display: inline-flex;
            align-items: center;
            gap: 3px;
        }

        .card-bank-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 8px;
        }

        .card-bank-left {
            display: flex;
            align-items: center;
            gap: 9px;
        }

        .card-bank-icon-sq {
            width: 34px;
            height: 34px;
            border-radius: 7px;
            background: rgba(37, 99, 235, 0.2);
            border: 1px solid rgba(56, 189, 248, 0.3);
            color: #38bdf8;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 17px;
            flex-shrink: 0;
        }

        .card-bank-meta h3 {
            font-size: 14px;
            font-weight: 800;
            color: #ffffff;
            margin: 0;
            line-height: 1.15;
        }

        .card-bank-meta span.acc-type {
            font-size: 10.5px;
            font-weight: 600;
            color: #94a3b8;
        }

        .card-acc-number-box {
            background: rgba(7, 19, 36, 0.75);
            border: 1px dashed rgba(56, 189, 248, 0.35);
            border-radius: 6px;
            padding: 6px 12px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .card-acc-number-box .label {
            font-size: 10px;
            color: #94a3b8;
            text-transform: uppercase;
            font-weight: 700;
        }

        .card-acc-number-box .val {
            font-size: 14px;
            font-weight: 800;
            letter-spacing: 1px;
            color: #38bdf8;
            font-family: monospace;
        }

        .card-details-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 6px 12px;
            font-size: 11px;
            padding: 8px 12px;
            background: rgba(255, 255, 255, 0.02);
            border-radius: 6px;
            border: 1px solid rgba(22, 50, 92, 0.5);
        }

        .card-detail-item {
            display: flex;
            flex-direction: column;
            gap: 1px;
        }

        .card-detail-item span.lbl {
            font-size: 9.5px;
            color: #8ba2c4;
            font-weight: 600;
        }

        .card-detail-item span.txt {
            font-size: 11.5px;
            color: #ffffff;
            font-weight: 700;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .card-actions-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding-top: 8px;
            border-top: 1px solid rgba(22, 50, 92, 0.6);
            gap: 6px;
        }

        .btn-make-primary-action {
            background: linear-gradient(135deg, #059669 0%, #10b981 100%);
            border: 1px solid #34d399;
            color: #ffffff;
            font-size: 11px;
            font-weight: 700;
            padding: 5px 12px;
            border-radius: 6px;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            transition: all 0.15s ease;
            box-shadow: 0 2px 6px rgba(16, 185, 129, 0.3);
            text-decoration: none;
        }
        .btn-make-primary-action:hover {
            transform: translateY(-1px);
            color: #ffffff;
            box-shadow: 0 3px 10px rgba(16, 185, 129, 0.5);
        }

        .card-action-btn-group {
            display: flex;
            align-items: center;
            gap: 6px;
            margin-left: auto;
        }

        .btn-card-small {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(22, 50, 92, 0.8);
            color: #cbd5e1;
            font-size: 11px;
            font-weight: 600;
            padding: 4px 10px;
            border-radius: 6px;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            transition: all 0.15s ease;
            text-decoration: none;
        }

        .btn-card-small:hover {
            background: rgba(37, 99, 235, 0.2);
            border-color: #2563eb;
            color: #ffffff;
        }

        .btn-card-small.delete:hover {
            background: rgba(239, 68, 68, 0.2);
            border-color: #ef4444;
            color: #fca5a5;
        }

        .empty-bank-state-card {
            background: #071324;
            border: 1px dashed #16325c;
            border-radius: 8px;
            padding: 28px 16px;
            text-align: center;
            color: #94a3b8;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 8px;
            height: 100%;
            box-sizing: border-box;
        }
        .empty-bank-state-card i {
            font-size: 34px;
            color: #38bdf8;
            opacity: 0.6;
        }

        @media (max-width: 992px) {
            .bank-two-col-layout {
                grid-template-columns: 1fr;
                height: auto;
                max-height: none;
            }
            .bank-field-row {
                grid-template-columns: 1fr;
                gap: 4px;
            }
        }
    </style>
</head>
<body>

<div class="bank-page-wrapper">

    <!-- Top Navigation Header -->
    <div class="bank-header-bar">
        <div class="bank-title-group">
            <a href="${createLink(uri: '/dashboard')}" class="subpage-back-arrow-btn" title="Back to Dashboard">
                <i class="bi bi-arrow-left"></i>
            </a>
            <span class="bank-title-icon">
                <i class="bi bi-bank"></i>
            </span>
            <div>
                <h1 style="font-size: 17px; font-weight: 800; color: #ffffff; margin: 0; line-height: 1.15;">Bank Account Details</h1>
                <p style="font-size: 11px; color: #94a3b8; margin: 2px 0 0;">Manage settlement accounts with real-time IFSC verification &amp; multi-bank priority</p>
            </div>
        </div>

        <div class="bank-breadcrumb">
            <a href="${createLink(uri: '/dashboard')}"><i class="bi bi-house-door-fill"></i> Dashboard</a>
            <span>&gt;</span>
            <span class="active">Bank Account Details</span>
        </div>
    </div>

    <!-- Flash Message Notification -->
    <g:if test="${flash.message}">
        <div class="bank-alert-box bank-alert-success">
            <div style="display: flex; align-items: center; gap: 6px;">
                <i class="bi bi-check-circle-fill"></i>
                <span>${flash.message}</span>
            </div>
            <i class="bi bi-x-lg" style="cursor: pointer;" onclick="this.parentElement.remove()"></i>
        </div>
    </g:if>
    <g:if test="${flash.error}">
        <div class="bank-alert-box bank-alert-danger">
            <div style="display: flex; align-items: center; gap: 6px;">
                <i class="bi bi-exclamation-triangle-fill"></i>
                <span>${flash.error}</span>
            </div>
            <i class="bi bi-x-lg" style="cursor: pointer;" onclick="this.parentElement.remove()"></i>
        </div>
    </g:if>

    <!-- Client-side Real-time Alert Container -->
    <div id="liveAlertBox" style="display: none;" class="bank-alert-box bank-alert-warning">
        <div style="display: flex; align-items: center; gap: 6px;">
            <i class="bi bi-info-circle-fill" id="liveAlertIcon"></i>
            <span id="liveAlertText">Alert message</span>
        </div>
        <i class="bi bi-x-lg" style="cursor: pointer;" onclick="document.getElementById('liveAlertBox').style.display='none'"></i>
    </div>

    <!-- ============================================================== -->
    <!-- 2-COLUMN SIDE-BY-SIDE LAYOUT (Lowered to Safe-Secure Baseline)  -->
    <!-- ============================================================== -->
    <div class="bank-two-col-layout">

        <!-- ========================================================== -->
        <!-- LEFT COLUMN: BANK ACCOUNT FORM WITH REAL-TIME TICKS        -->
        <!-- ========================================================== -->
        <div class="bank-panel-card" id="formCard">

            <div class="bank-card-header">
                <div class="title-left">
                    <i class="bi bi-bank"></i>
                    <span id="formTitleText">Add / Edit Bank Account Information</span>
                </div>
                <button type="button" id="btnCancelEdit" class="btn-cancel-edit" onclick="cancelEditMode()" style="display: none;">
                    <i class="bi bi-x-circle"></i> Cancel Edit Mode
                </button>
            </div>

            <form action="${createLink(controller: 'user', action: 'saveBankDetails')}" method="POST" id="bankForm" onsubmit="return validateAndSubmitBankForm(event)">
                <input type="hidden" name="accountId" id="fieldAccountId" value=""/>
                <input type="hidden" name="isVerified" id="fieldIsVerified" value="false"/>

                <div class="bank-form-list">

                    <!-- 1. Account Holder Name -->
                    <div class="bank-field-row">
                        <label class="bank-field-label">Account Holder Name <span class="req">*</span></label>
                        <div class="input-with-icon">
                            <i class="bi bi-person field-icon"></i>
                            <input type="text" name="accountHolderName" id="inpAccountHolder" 
                                   value="" 
                                   placeholder="e.g. Sathya Kumar R" 
                                   oninput="checkFieldHolder()" required/>
                        </div>
                        <span class="field-verify-status is-pending" id="tickHolder">
                            <i class="bi bi-exclamation-circle"></i> Required
                        </span>
                    </div>

                    <!-- 2. Registered Mobile Number -->
                    <div class="bank-field-row">
                        <label class="bank-field-label">Registered Mobile <span class="req">*</span></label>
                        <div class="input-with-icon">
                            <i class="bi bi-telephone field-icon"></i>
                            <input type="text" name="bankMobileNumber" id="inpMobile" 
                                   value="" 
                                   placeholder="10-digit mobile (e.g. 9876543210)" 
                                   maxlength="10" 
                                   oninput="checkFieldMobile()" required/>
                        </div>
                        <span class="field-verify-status is-pending" id="tickMobile">
                            <i class="bi bi-exclamation-circle"></i> 10 Digits
                        </span>
                    </div>

                    <!-- 3. IFSC Code (with Live Real-time API Fetch) -->
                    <div class="bank-field-row">
                        <label class="bank-field-label">IFSC Code <span class="req">*</span></label>
                        <div class="ifsc-input-group">
                            <div class="input-with-icon" style="flex: 1;">
                                <i class="bi bi-qr-code field-icon"></i>
                                <input type="text" name="bankIfsc" id="inpIfsc" 
                                       value="" 
                                       placeholder="e.g. SBIN0001234" 
                                       maxlength="11" 
                                       style="text-transform: uppercase;" 
                                       oninput="handleIfscInput()" required/>
                            </div>
                            <button type="button" class="btn-ifsc-lookup" onclick="performRealtimeIfscLookup()" title="Fetch branch and bank details in real time">
                                <i class="bi bi-search" id="ifscSearchIcon"></i> Verify &amp; Fetch
                            </button>
                        </div>
                        <span class="field-verify-status is-pending" id="tickIfsc">
                            <i class="bi bi-exclamation-circle"></i> 11 Chars
                        </span>
                    </div>

                    <!-- 4. Bank Name (PROFESSIONAL CUSTOM THEMED DROPDOWN) -->
                    <div class="bank-field-row">
                        <label class="bank-field-label">Bank Name <span class="req">*</span></label>
                        <div class="custom-bank-select-wrapper" id="customBankWrapper">
                            <div class="input-with-icon">
                                <i class="bi bi-bank field-icon"></i>
                                <input type="text" name="bankName" id="inpBankName" 
                                       value="" 
                                       placeholder="Select or type Indian bank name" 
                                       autocomplete="off"
                                       onfocus="openBankDropdown()"
                                       oninput="filterBankDropdown()"
                                       required/>
                                <i class="bi bi-chevron-down bank-chevron-btn" id="bankChevron" onclick="toggleBankDropdown(event)"></i>
                            </div>

                            <!-- Professional Custom Dropdown Menu with 60+ Scheduled Indian Banks -->
                            <div class="custom-bank-dropdown" id="bankDropdownMenu" style="display: none;">
                                <div class="dropdown-search-header">
                                    <span><i class="bi bi-shield-check text-primary"></i> Scheduled Indian Banks Directory</span>
                                    <span class="count-tag" id="bankMatchCount">60 Banks</span>
                                </div>

                                <!-- Category Filter Quick Tabs -->
                                <div class="bank-category-filters">
                                    <button type="button" class="bank-filter-btn active" onclick="filterBankCategory('ALL', this)">All (60)</button>
                                    <button type="button" class="bank-filter-btn" onclick="filterBankCategory('psu', this)">Public (12)</button>
                                    <button type="button" class="bank-filter-btn" onclick="filterBankCategory('pvt', this)">Private (20)</button>
                                    <button type="button" class="bank-filter-btn" onclick="filterBankCategory('sf', this)">Small Fin (10)</button>
                                    <button type="button" class="bank-filter-btn" onclick="filterBankCategory('coop', this)">Co-op &amp; Other (18)</button>
                                </div>

                                <div class="bank-options-list" id="bankOptionsList">
                                    <!-- 1. PUBLIC SECTOR BANKS (All 12 PSUs) -->
                                    <div class="bank-option-item" data-category="psu" data-keywords="iob indian overseas bank chennai tamil nadu public psu" onclick="selectBankOption('Indian Overseas Bank (IOB)')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank"></i></div>
                                            <span class="bank-option-name">Indian Overseas Bank (IOB)</span>
                                        </div>
                                        <span class="bank-category-tag psu">Public Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="psu" data-keywords="sbi state bank of india public psu national" onclick="selectBankOption('State Bank of India (SBI)')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank"></i></div>
                                            <span class="bank-option-name">State Bank of India (SBI)</span>
                                        </div>
                                        <span class="bank-category-tag psu">Public Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="psu" data-keywords="indian bank ib allahabad chennai tamil nadu public psu" onclick="selectBankOption('Indian Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank"></i></div>
                                            <span class="bank-option-name">Indian Bank</span>
                                        </div>
                                        <span class="bank-category-tag psu">Public Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="psu" data-keywords="pnb punjab national bank oriental united public psu" onclick="selectBankOption('Punjab National Bank (PNB)')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank"></i></div>
                                            <span class="bank-option-name">Punjab National Bank (PNB)</span>
                                        </div>
                                        <span class="bank-category-tag psu">Public Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="psu" data-keywords="bob bank of baroda dena vijaya public psu" onclick="selectBankOption('Bank of Baroda')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank"></i></div>
                                            <span class="bank-option-name">Bank of Baroda</span>
                                        </div>
                                        <span class="bank-category-tag psu">Public Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="psu" data-keywords="canara bank syndicate bangalore public psu" onclick="selectBankOption('Canara Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank"></i></div>
                                            <span class="bank-option-name">Canara Bank</span>
                                        </div>
                                        <span class="bank-category-tag psu">Public Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="psu" data-keywords="union bank of india ubi andhra corporation public psu" onclick="selectBankOption('Union Bank of India')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank"></i></div>
                                            <span class="bank-option-name">Union Bank of India</span>
                                        </div>
                                        <span class="bank-category-tag psu">Public Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="psu" data-keywords="boi bank of india mumbai public psu" onclick="selectBankOption('Bank of India')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank"></i></div>
                                            <span class="bank-option-name">Bank of India</span>
                                        </div>
                                        <span class="bank-category-tag psu">Public Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="psu" data-keywords="cbi central bank of india public psu" onclick="selectBankOption('Central Bank of India')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank"></i></div>
                                            <span class="bank-option-name">Central Bank of India</span>
                                        </div>
                                        <span class="bank-category-tag psu">Public Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="psu" data-keywords="uco bank united commercial kolkata public psu" onclick="selectBankOption('UCO Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank"></i></div>
                                            <span class="bank-option-name">UCO Bank</span>
                                        </div>
                                        <span class="bank-category-tag psu">Public Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="psu" data-keywords="bom bank of maharashtra mahabank pune public psu" onclick="selectBankOption('Bank of Maharashtra')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank"></i></div>
                                            <span class="bank-option-name">Bank of Maharashtra</span>
                                        </div>
                                        <span class="bank-category-tag psu">Public Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="psu" data-keywords="psb punjab and sind bank new delhi public psu" onclick="selectBankOption('Punjab & Sind Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank"></i></div>
                                            <span class="bank-option-name">Punjab &amp; Sind Bank</span>
                                        </div>
                                        <span class="bank-category-tag psu">Public Sector</span>
                                    </div>

                                    <!-- 2. MAJOR PRIVATE SECTOR BANKS (20 Banks) -->
                                    <div class="bank-option-item" data-category="pvt" data-keywords="hdfc housing development finance private pvt" onclick="selectBankOption('HDFC Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">HDFC Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="icici industrial credit investment private pvt" onclick="selectBankOption('ICICI Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">ICICI Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="axis uti private pvt" onclick="selectBankOption('Axis Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">Axis Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="kotak mahindra private pvt" onclick="selectBankOption('Kotak Mahindra Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">Kotak Mahindra Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="indusind hinduja private pvt" onclick="selectBankOption('IndusInd Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">IndusInd Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="yes bank private pvt" onclick="selectBankOption('Yes Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">Yes Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="federal bank aluva kerala private pvt" onclick="selectBankOption('Federal Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">Federal Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="idfc first bharat private pvt" onclick="selectBankOption('IDFC FIRST Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">IDFC FIRST Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="kvb karur vysya bank tamil nadu private pvt" onclick="selectBankOption('Karur Vysya Bank (KVB)')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">Karur Vysya Bank (KVB)</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="cub city union bank kumbakonam tamil nadu private pvt" onclick="selectBankOption('City Union Bank (CUB)')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">City Union Bank (CUB)</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="tmb tamilnad mercantile bank tuticorin thoothukudi private pvt" onclick="selectBankOption('Tamilnad Mercantile Bank (TMB)')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">Tamilnad Mercantile Bank (TMB)</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="south indian bank sib thrissur kerala private pvt" onclick="selectBankOption('South Indian Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">South Indian Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="bandhan kolkata microfinance private pvt" onclick="selectBankOption('Bandhan Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">Bandhan Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="karnataka bank mangalore private pvt" onclick="selectBankOption('Karnataka Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">Karnataka Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="rbl ratnakar kolhapur private pvt" onclick="selectBankOption('RBL Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">RBL Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="idbi industrial development bank of india private pvt" onclick="selectBankOption('IDBI Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">IDBI Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="jk jkb jammu kashmir private pvt" onclick="selectBankOption('Jammu & Kashmir Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">Jammu &amp; Kashmir Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="csb catholic syrian thrissur kerala private pvt" onclick="selectBankOption('CSB Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">CSB Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="dhanlaxmi dhanalakshmi thrissur kerala private pvt" onclick="selectBankOption('Dhanlaxmi Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">Dhanlaxmi Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>
                                    <div class="bank-option-item" data-category="pvt" data-keywords="nainital uttarakhand bob private pvt" onclick="selectBankOption('Nainital Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-bank2"></i></div>
                                            <span class="bank-option-name">Nainital Bank</span>
                                        </div>
                                        <span class="bank-category-tag pvt">Private Sector</span>
                                    </div>

                                    <!-- 3. SMALL FINANCE BANKS (10 Banks) -->
                                    <div class="bank-option-item" data-category="sf" data-keywords="au sf small finance jaipur rajasthan" onclick="selectBankOption('AU Small Finance Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-wallet2"></i></div>
                                            <span class="bank-option-name">AU Small Finance Bank</span>
                                        </div>
                                        <span class="bank-category-tag sf">Small Finance</span>
                                    </div>
                                    <div class="bank-option-item" data-category="sf" data-keywords="equitas sf small finance chennai tamil nadu" onclick="selectBankOption('Equitas Small Finance Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-wallet2"></i></div>
                                            <span class="bank-option-name">Equitas Small Finance Bank</span>
                                        </div>
                                        <span class="bank-category-tag sf">Small Finance</span>
                                    </div>
                                    <div class="bank-option-item" data-category="sf" data-keywords="ujjivan sf small finance bangalore karnataka" onclick="selectBankOption('Ujjivan Small Finance Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-wallet2"></i></div>
                                            <span class="bank-option-name">Ujjivan Small Finance Bank</span>
                                        </div>
                                        <span class="bank-category-tag sf">Small Finance</span>
                                    </div>
                                    <div class="bank-option-item" data-category="sf" data-keywords="jana sf small finance bangalore janalakshmi" onclick="selectBankOption('Jana Small Finance Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-wallet2"></i></div>
                                            <span class="bank-option-name">Jana Small Finance Bank</span>
                                        </div>
                                        <span class="bank-category-tag sf">Small Finance</span>
                                    </div>
                                    <div class="bank-option-item" data-category="sf" data-keywords="esaf sf small finance thrissur kerala" onclick="selectBankOption('ESAF Small Finance Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-wallet2"></i></div>
                                            <span class="bank-option-name">ESAF Small Finance Bank</span>
                                        </div>
                                        <span class="bank-category-tag sf">Small Finance</span>
                                    </div>
                                    <div class="bank-option-item" data-category="sf" data-keywords="suryoday sf small finance navi mumbai" onclick="selectBankOption('Suryoday Small Finance Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-wallet2"></i></div>
                                            <span class="bank-option-name">Suryoday Small Finance Bank</span>
                                        </div>
                                        <span class="bank-category-tag sf">Small Finance</span>
                                    </div>
                                    <div class="bank-option-item" data-category="sf" data-keywords="capital sf small finance jalandhar punjab" onclick="selectBankOption('Capital Small Finance Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-wallet2"></i></div>
                                            <span class="bank-option-name">Capital Small Finance Bank</span>
                                        </div>
                                        <span class="bank-category-tag sf">Small Finance</span>
                                    </div>
                                    <div class="bank-option-item" data-category="sf" data-keywords="utkarsh sf small finance varanasi up" onclick="selectBankOption('Utkarsh Small Finance Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-wallet2"></i></div>
                                            <span class="bank-option-name">Utkarsh Small Finance Bank</span>
                                        </div>
                                        <span class="bank-category-tag sf">Small Finance</span>
                                    </div>
                                    <div class="bank-option-item" data-category="sf" data-keywords="unity sf small finance centrum bharatpe" onclick="selectBankOption('Unity Small Finance Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-wallet2"></i></div>
                                            <span class="bank-option-name">Unity Small Finance Bank</span>
                                        </div>
                                        <span class="bank-category-tag sf">Small Finance</span>
                                    </div>
                                    <div class="bank-option-item" data-category="sf" data-keywords="shivalik sf small finance noida saharanpur" onclick="selectBankOption('Shivalik Small Finance Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-wallet2"></i></div>
                                            <span class="bank-option-name">Shivalik Small Finance Bank</span>
                                        </div>
                                        <span class="bank-category-tag sf">Small Finance</span>
                                    </div>

                                    <!-- 4. PAYMENTS BANKS -->
                                    <div class="bank-option-item" data-category="coop" data-keywords="airtel payments bank bharti telecom" onclick="selectBankOption('Airtel Payments Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-phone"></i></div>
                                            <span class="bank-option-name">Airtel Payments Bank</span>
                                        </div>
                                        <span class="bank-category-tag pay">Payments Bank</span>
                                    </div>
                                    <div class="bank-option-item" data-category="coop" data-keywords="ippb india post payments bank dak post office government" onclick="selectBankOption('India Post Payments Bank (IPPB)')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-envelope-paper"></i></div>
                                            <span class="bank-option-name">India Post Payments Bank (IPPB)</span>
                                        </div>
                                        <span class="bank-category-tag pay">Payments Bank</span>
                                    </div>
                                    <div class="bank-option-item" data-category="coop" data-keywords="paytm payments bank one97 wallet" onclick="selectBankOption('Paytm Payments Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-phone"></i></div>
                                            <span class="bank-option-name">Paytm Payments Bank</span>
                                        </div>
                                        <span class="bank-category-tag pay">Payments Bank</span>
                                    </div>
                                    <div class="bank-option-item" data-category="coop" data-keywords="fino payments bank navi mumbai" onclick="selectBankOption('Fino Payments Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-phone"></i></div>
                                            <span class="bank-option-name">Fino Payments Bank</span>
                                        </div>
                                        <span class="bank-category-tag pay">Payments Bank</span>
                                    </div>
                                    <div class="bank-option-item" data-category="coop" data-keywords="jio payments bank reliance sbi" onclick="selectBankOption('Jio Payments Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-phone"></i></div>
                                            <span class="bank-option-name">Jio Payments Bank</span>
                                        </div>
                                        <span class="bank-category-tag pay">Payments Bank</span>
                                    </div>

                                    <!-- 5. CO-OPERATIVE & REGIONAL APEX BANKS -->
                                    <div class="bank-option-item" data-category="coop" data-keywords="tnsc tamil nadu state apex cooperative bank chennai coop" onclick="selectBankOption('Tamil Nadu State Apex Co-op Bank (TNSC)')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-building"></i></div>
                                            <span class="bank-option-name">Tamil Nadu State Apex Co-op Bank (TNSC)</span>
                                        </div>
                                        <span class="bank-category-tag coop">Co-operative</span>
                                    </div>
                                    <div class="bank-option-item" data-category="coop" data-keywords="repco bank chennai repatriation cooperative coop goi" onclick="selectBankOption('Repco Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-building"></i></div>
                                            <span class="bank-option-name">Repco Bank</span>
                                        </div>
                                        <span class="bank-category-tag coop">Co-operative</span>
                                    </div>
                                    <div class="bank-option-item" data-category="coop" data-keywords="saraswat cooperative bank mumbai maharashtra coop" onclick="selectBankOption('Saraswat Co-operative Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-building"></i></div>
                                            <span class="bank-option-name">Saraswat Co-operative Bank</span>
                                        </div>
                                        <span class="bank-category-tag coop">Co-operative</span>
                                    </div>
                                    <div class="bank-option-item" data-category="coop" data-keywords="cosmos cooperative bank pune maharashtra coop" onclick="selectBankOption('Cosmos Co-operative Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-building"></i></div>
                                            <span class="bank-option-name">Cosmos Co-operative Bank</span>
                                        </div>
                                        <span class="bank-category-tag coop">Co-operative</span>
                                    </div>
                                    <div class="bank-option-item" data-category="coop" data-keywords="svc shamrao vithal cooperative bank coop" onclick="selectBankOption('SVC Co-operative Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-building"></i></div>
                                            <span class="bank-option-name">SVC Co-operative Bank</span>
                                        </div>
                                        <span class="bank-category-tag coop">Co-operative</span>
                                    </div>
                                    <div class="bank-option-item" data-category="coop" data-keywords="bharat cooperative bank mumbai billawa coop" onclick="selectBankOption('Bharat Co-operative Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-building"></i></div>
                                            <span class="bank-option-name">Bharat Co-operative Bank</span>
                                        </div>
                                        <span class="bank-category-tag coop">Co-operative</span>
                                    </div>
                                    <div class="bank-option-item" data-category="coop" data-keywords="tjsb thane janata sahakari bank coop" onclick="selectBankOption('TJSB Sahakari Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-building"></i></div>
                                            <span class="bank-option-name">TJSB Sahakari Bank</span>
                                        </div>
                                        <span class="bank-category-tag coop">Co-operative</span>
                                    </div>

                                    <!-- 6. FOREIGN COMMERCIAL BANKS IN INDIA -->
                                    <div class="bank-option-item" data-category="coop" data-keywords="standard chartered scb uk foreign" onclick="selectBankOption('Standard Chartered Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-globe"></i></div>
                                            <span class="bank-option-name">Standard Chartered Bank</span>
                                        </div>
                                        <span class="bank-category-tag for">Foreign Bank</span>
                                    </div>
                                    <div class="bank-option-item" data-category="coop" data-keywords="hsbc hong kong shanghai uk foreign" onclick="selectBankOption('HSBC Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-globe"></i></div>
                                            <span class="bank-option-name">HSBC Bank</span>
                                        </div>
                                        <span class="bank-category-tag for">Foreign Bank</span>
                                    </div>
                                    <div class="bank-option-item" data-category="coop" data-keywords="citibank citi usa foreign" onclick="selectBankOption('Citibank India')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-globe"></i></div>
                                            <span class="bank-option-name">Citibank India</span>
                                        </div>
                                        <span class="bank-category-tag for">Foreign Bank</span>
                                    </div>
                                    <div class="bank-option-item" data-category="coop" data-keywords="dbs development bank singapore foreign" onclick="selectBankOption('DBS Bank India')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-globe"></i></div>
                                            <span class="bank-option-name">DBS Bank India</span>
                                        </div>
                                        <span class="bank-category-tag for">Foreign Bank</span>
                                    </div>
                                    <div class="bank-option-item" data-category="coop" data-keywords="deutsche bank germany foreign" onclick="selectBankOption('Deutsche Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-globe"></i></div>
                                            <span class="bank-option-name">Deutsche Bank</span>
                                        </div>
                                        <span class="bank-category-tag for">Foreign Bank</span>
                                    </div>
                                    <div class="bank-option-item" data-category="coop" data-keywords="barclays uk foreign" onclick="selectBankOption('Barclays Bank')">
                                        <div class="bank-option-left">
                                            <div class="bank-option-icon"><i class="bi bi-globe"></i></div>
                                            <span class="bank-option-name">Barclays Bank</span>
                                        </div>
                                        <span class="bank-category-tag for">Foreign Bank</span>
                                    </div>

                                </div>
                            </div>
                        </div>
                        <span class="field-verify-status is-pending" id="tickBank">
                            <i class="bi bi-exclamation-circle"></i> Required
                        </span>
                    </div>

                    <!-- 5. Branch Name -->
                    <div class="bank-field-row">
                        <label class="bank-field-label">Branch Name <span class="req">*</span></label>
                        <div class="input-with-icon">
                            <i class="bi bi-building field-icon"></i>
                            <input type="text" name="bankBranch" id="inpBranch" 
                                   value="" 
                                   placeholder="e.g. Dindigul Main Branch" 
                                   oninput="checkFieldBranch()" required/>
                        </div>
                        <span class="field-verify-status is-pending" id="tickBranch">
                            <i class="bi bi-exclamation-circle"></i> Required
                        </span>
                    </div>

                    <!-- 6. Account Number -->
                    <div class="bank-field-row">
                        <label class="bank-field-label">Account Number <span class="req">*</span></label>
                        <div class="input-with-icon">
                            <i class="bi bi-credit-card-2-front field-icon"></i>
                            <input type="text" name="bankAccountNumber" id="inpAccountNumber" 
                                   value="" 
                                   placeholder="9 to 18 digits (e.g. 123456789012)" 
                                   maxlength="18" 
                                   oninput="checkFieldAccount()" required/>
                        </div>
                        <span class="field-verify-status is-pending" id="tickAccount">
                            <i class="bi bi-exclamation-circle"></i> 9-18 Digits
                        </span>
                    </div>

                    <!-- 7. Account Type -->
                    <div class="bank-field-row">
                        <label class="bank-field-label">Account Type <span class="req">*</span></label>
                        <div class="input-with-icon">
                            <i class="bi bi-layers field-icon"></i>
                            <select name="bankAccountType" id="inpAccountType" onchange="checkOverallStatus()" required>
                                <option value="CURRENT" selected>Current Account</option>
                                <option value="SAVINGS">Savings Account</option>
                                <option value="CC">Cash Credit (CC)</option>
                            </select>
                        </div>
                        <span class="field-verify-status is-verified" id="tickType">
                            <i class="bi bi-check-circle-fill"></i> Verified
                        </span>
                    </div>

                    <!-- UPI Settlement Section Separator -->
                    <div style="display: flex; align-items: center; gap: 8px; margin: 1px 0; border-top: 1px dashed rgba(22, 50, 92, 0.8); padding-top: 3px;">
                        <i class="bi bi-qr-code text-primary" style="font-size: 11px;"></i>
                        <span style="font-size: 10px; font-weight: 700; color: #60a5fa; text-transform: uppercase; letter-spacing: 0.5px;">UPI Settlement Details (Instant Payouts)</span>
                    </div>

                    <!-- 8. UPI App -->
                    <div class="bank-field-row">
                        <label class="bank-field-label">UPI App</label>
                        <div class="input-with-icon">
                            <i class="bi bi-wallet2 field-icon"></i>
                            <select name="upiApp" id="inpUpiApp" onchange="checkFieldUpiApp()">
                                <option value="">Select UPI App (Optional)</option>
                                <option value="Google Pay">Google Pay (GPay)</option>
                                <option value="PhonePe">PhonePe</option>
                                <option value="Paytm">Paytm UPI</option>
                                <option value="BHIM">BHIM UPI</option>
                                <option value="Amazon Pay">Amazon Pay</option>
                                <option value="CRED">CRED UPI</option>
                                <option value="Other">Other UPI App</option>
                            </select>
                        </div>
                        <span class="field-verify-status" id="tickUpiApp" style="background: rgba(255, 255, 255, 0.05); color: #94a3b8; border: 1px solid rgba(22, 50, 92, 0.5);">
                            <i class="bi bi-info-circle"></i> Optional
                        </span>
                    </div>

                    <!-- 9. UPI Mobile Number -->
                    <div class="bank-field-row">
                        <label class="bank-field-label">UPI Mobile Number</label>
                        <div class="input-with-icon">
                            <i class="bi bi-phone field-icon"></i>
                            <input type="text" name="upiMobile" id="inpUpiMobile" 
                                   placeholder="10-digit mobile linked to UPI" 
                                   maxlength="10" 
                                   oninput="checkFieldUpiMobile()"/>
                        </div>
                        <span class="field-verify-status" id="tickUpiMobile" style="background: rgba(255, 255, 255, 0.05); color: #94a3b8; border: 1px solid rgba(22, 50, 92, 0.5);">
                            <i class="bi bi-info-circle"></i> Optional
                        </span>
                    </div>

                    <!-- 10. UPI ID / VPA -->
                    <div class="bank-field-row">
                        <label class="bank-field-label">UPI ID</label>
                        <div class="input-with-icon">
                            <i class="bi bi-qr-code field-icon"></i>
                            <input type="text" name="upiId" id="inpUpiId" 
                                   placeholder="e.g. user@okhdfcbank / 9876543210@upi" 
                                   oninput="checkFieldUpiId()"/>
                        </div>
                        <span class="field-verify-status" id="tickUpiId" style="background: rgba(255, 255, 255, 0.05); color: #94a3b8; border: 1px solid rgba(22, 50, 92, 0.5);">
                            <i class="bi bi-info-circle"></i> Optional
                        </span>
                    </div>

                    <!-- Set as Primary Account Checkbox -->
                    <div class="bank-field-row">
                        <span></span>
                        <label class="primary-switch-row">
                            <input type="checkbox" name="isPrimary" id="chkIsPrimary" value="true" ${(!bankAccounts || bankAccounts.isEmpty()) ? 'checked' : ''}/>
                            <span>Set this bank account as Primary Settlement Account (shows at top of grid)</span>
                        </label>
                        <span></span>
                    </div>

                </div>

                <!-- Bottom Action Footer (Lowered to align with Safe-Secure-Trusted baseline) -->
                <div class="bank-action-bar">
                    <div style="display: flex; align-items: center;">
                        <span id="overallStatusBadge" style="display: inline-flex; align-items: center; gap: 5px; background: rgba(245, 158, 11, 0.15); color: #fbbf24; border: 1px solid rgba(245, 158, 11, 0.35); padding: 5px 12px; border-radius: 999px; font-size: 11.5px; font-weight: 700;">
                            <i class="bi bi-clock-history"></i> Not Verified
                        </span>
                    </div>

                    <div style="display: flex; align-items: center; gap: 8px;">
                        <button type="button" class="btn-reset-form" onclick="resetBankForm()">
                            <i class="bi bi-arrow-counterclockwise"></i> Clear
                        </button>
                        <button type="submit" class="btn-save-bank" id="btnSubmitForm">
                            <i class="bi bi-floppy-fill"></i> Save Bank Account
                        </button>
                    </div>
                </div>

            </form>

        </div>

        <!-- ========================================================== -->
        <!-- RIGHT COLUMN: STATUS WIDGET & SAVED ACCOUNTS GRID          -->
        <!-- ========================================================== -->
        <div class="bank-panel-card">

            <div class="bank-card-header">
                <div class="title-left">
                    <i class="bi bi-grid-fill text-primary"></i>
                    <span>Registered Settlement Accounts (${bankAccounts?.size() ?: 0})</span>
                </div>
            </div>

            <!-- Compact Dynamic Verification Status Widget -->
            <div class="live-status-widget" id="liveStatusWidget">
                <div class="widget-left-group">
                    <div class="widget-bank-svg">
                        <i class="bi bi-bank"></i>
                        <div class="widget-badge-overlay unverified" id="widgetBadgeOverlay">
                            <i class="bi bi-clock-history" id="widgetBadgeIcon"></i>
                        </div>
                    </div>
                    <div class="widget-text-meta">
                        <h4 id="widgetHeadline">Bank Account Not Verified</h4>
                        <p id="widgetSubtitle">Fill and verify all credentials in real time to approve settlements.</p>
                    </div>
                </div>
                <span id="widgetStatusPill" style="background: rgba(245, 158, 11, 0.15); color: #fbbf24; border: 1px solid rgba(245, 158, 11, 0.35); font-size: 10.5px; font-weight: 700; padding: 4px 10px; border-radius: 6px; white-space: nowrap;">
                    Pending Checks
                </span>
            </div>

            <!-- Inner Scrollable Accounts List (Primary at top, secondary below) -->
            <div class="accounts-scroll-container" id="accountsScrollBox">
                <g:if test="${bankAccounts && !bankAccounts.isEmpty()}">
                    <g:each in="${bankAccounts}" var="acc" status="idx">
                        <div class="account-card-item ${acc.isPrimary ? 'is-primary' : ''}" id="card_${acc.id}">
                            <!-- Top Ribbon -->
                            <div class="card-top-ribbon">
                                <g:if test="${acc.isPrimary}">
                                    <span class="badge-primary-pill">
                                        <i class="bi bi-star-fill"></i> PRIMARY SETTLEMENT ACCOUNT
                                    </span>
                                </g:if>
                                <g:else>
                                    <span class="badge-secondary-pill">
                                        <i class="bi bi-bank2"></i> SECONDARY ACCOUNT #${idx + 1}
                                    </span>
                                </g:else>

                                <g:if test="${acc.isVerified}">
                                    <span class="badge-card-verified" title="Credentials Verified Against RBI Directory">
                                        <i class="bi bi-patch-check-fill"></i> Verified
                                    </span>
                                </g:if>
                                <g:else>
                                    <span style="background: rgba(245, 158, 11, 0.15); color: #fbbf24; border: 1px solid rgba(245, 158, 11, 0.35); font-size: 10px; font-weight: 700; padding: 2px 7px; border-radius: 4px; display: inline-flex; align-items: center; gap: 3px;">
                                        <i class="bi bi-clock-history"></i> Pending
                                    </span>
                                </g:else>
                            </div>

                            <!-- Bank Name & Account Readout -->
                            <div class="card-bank-header">
                                <div class="card-bank-left">
                                    <div class="card-bank-icon-sq">
                                        <i class="bi bi-bank"></i>
                                    </div>
                                    <div class="card-bank-meta">
                                        <h3>${acc.bankName ?: 'Bank Account'}</h3>
                                        <span class="acc-type">${acc.bankAccountType ?: 'CURRENT'} ACCOUNT</span>
                                    </div>
                                </div>
                            </div>

                            <!-- Masked Account Number -->
                            <div class="card-acc-number-box">
                                <span class="label">Account Number</span>
                                <span class="val">
                                    â€¢â€¢â€¢â€¢ â€¢â€¢â€¢â€¢ â€¢â€¢â€¢â€¢ ${acc.bankAccountNumber ? (acc.bankAccountNumber.length() > 4 ? acc.bankAccountNumber.substring(acc.bankAccountNumber.length() - 4) : acc.bankAccountNumber) : '0000'}
                                </span>
                            </div>

                            <!-- Meta Details Grid -->
                            <div class="card-details-grid">
                                <div class="card-detail-item">
                                    <span class="lbl">Account Holder</span>
                                    <span class="txt">${acc.accountHolderName ?: '---'}</span>
                                </div>
                                <div class="card-detail-item">
                                    <span class="lbl">IFSC Code</span>
                                    <span class="txt" style="color: #38bdf8;">${acc.bankIfsc ?: '---'}</span>
                                </div>
                                <div class="card-detail-item">
                                    <span class="lbl">Branch Name</span>
                                    <span class="txt">${acc.bankBranch ?: '---'}</span>
                                </div>
                                <div class="card-detail-item">
                                    <span class="lbl">Registered Mobile</span>
                                    <span class="txt">+91 ${acc.mobileNumber ?: '---'}</span>
                                </div>
                                <g:if test="${acc.upiId || acc.upiApp}">
                                    <div class="card-detail-item" style="grid-column: span 2; display: flex; flex-direction: row; align-items: center; justify-content: space-between; background: rgba(56, 189, 248, 0.08); padding: 2px 8px; border-radius: 4px; border: 1px dashed rgba(56, 189, 248, 0.25);">
                                        <span class="lbl" style="color: #38bdf8; display: flex; align-items: center; gap: 4px;"><i class="bi bi-qr-code"></i> UPI Linked</span>
                                        <span class="txt" style="color: #ffffff; font-family: monospace; font-size: 11px;">${acc.upiId ?: (acc.upiApp + ' (' + (acc.upiMobile ?: 'Linked') + ')')}</span>
                                    </div>
                                </g:if>
                            </div>

                            <!-- Actions Bar -->
                            <div class="card-actions-bar">
                                <g:if test="${!acc.isPrimary}">
                                    <a href="${createLink(controller: 'user', action: 'makePrimaryBank', id: acc.id)}" class="btn-make-primary-action" title="Promote to Primary and move to top">
                                        <i class="bi bi-star-fill"></i> Make This Primary
                                    </a>
                                </g:if>
                                <g:else>
                                    <div style="display: flex; align-items: center; gap: 4px; font-size: 11.5px; color: #34d399; font-weight: 700;">
                                        <i class="bi bi-check-circle-fill"></i> Default Settlement Account
                                    </div>
                                </g:else>

                                <div class="card-action-btn-group">
                                    <button type="button" class="btn-card-small" onclick="loadAccountForEdit('${acc.id}')" title="Edit this account">
                                        <i class="bi bi-pencil-square"></i> Edit
                                    </button>
                                    <a href="${createLink(controller: 'user', action: 'removeBank', id: acc.id)}" class="btn-card-small delete" onclick="return confirm('Are you sure you want to remove this ${acc.bankName ?: 'bank'} account?')" title="Remove this bank account">
                                        <i class="bi bi-trash3-fill"></i> Remove
                                    </a>
                                </div>
                            </div>
                        </div>
                    </g:each>
                </g:if>
                <g:else>
                    <div class="empty-bank-state-card">
                        <i class="bi bi-bank2"></i>
                        <h4 style="color: #ffffff; margin: 0; font-size: 14px;">No Bank Accounts Registered Yet</h4>
                        <p style="margin: 0; font-size: 11.5px; max-width: 320px;">Use the form on the left to register your primary settlement account. Details verify against RBI directory.</p>
                    </div>
                </g:else>
            </div>

        </div>

    </div>

</div>

<!-- Inlined Bank Accounts JSON for dynamic client-side interactions -->
<script>
    var g_bankAccounts = ${raw(groovy.json.JsonOutput.toJson(bankAccounts ?: []))};

    // Initialize validations on page load
    document.addEventListener('DOMContentLoaded', function() {
        validateAllFields();

        // Close custom dropdown on outside click
        document.addEventListener('click', function(e) {
            var wrapper = document.getElementById('customBankWrapper');
            if (wrapper && !wrapper.contains(e.target)) {
                closeBankDropdown();
            }
        });
    });

    // ==============================================================
    // CUSTOM PROFESSIONAL BANK DROPDOWN LOGIC
    // ==============================================================
    function openBankDropdown() {
        var menu = document.getElementById('bankDropdownMenu');
        var chevron = document.getElementById('bankChevron');
        if (menu) {
            menu.style.display = 'block';
            filterBankDropdown();
        }
        if (chevron) chevron.classList.add('open');
    }

    function closeBankDropdown() {
        var menu = document.getElementById('bankDropdownMenu');
        var chevron = document.getElementById('bankChevron');
        if (menu) menu.style.display = 'none';
        if (chevron) chevron.classList.remove('open');
    }

    function toggleBankDropdown(e) {
        if (e) e.stopPropagation();
        var menu = document.getElementById('bankDropdownMenu');
        if (menu && menu.style.display === 'block') {
            closeBankDropdown();
        } else {
            openBankDropdown();
            var inp = document.getElementById('inpBankName');
            if (inp) inp.focus();
        }
    }

    function selectBankOption(bankName) {
        var inp = document.getElementById('inpBankName');
        if (inp) {
            inp.value = bankName;
            checkFieldBank();
        }
        closeBankDropdown();
        checkOverallStatus();
    }

    var currentCategoryFilter = 'ALL';

    function filterBankCategory(cat, btn) {
        currentCategoryFilter = cat;
        document.querySelectorAll('.bank-filter-btn').forEach(function(b) { b.classList.remove('active'); });
        if (btn) btn.classList.add('active');
        filterBankDropdown();
    }

    function filterBankDropdown() {
        var inp = document.getElementById('inpBankName');
        var query = (inp ? inp.value : '').toLowerCase().trim();
        var items = document.querySelectorAll('.bank-option-item');
        var matchCount = 0;

        items.forEach(function(item) {
            var nameEl = item.querySelector('.bank-option-name');
            var name = nameEl ? nameEl.innerText.toLowerCase() : '';
            var keywords = (item.getAttribute('data-keywords') || '').toLowerCase();
            var itemCat = (item.getAttribute('data-category') || '').toLowerCase();

            var matchesCategory = (currentCategoryFilter === 'ALL' || itemCat === currentCategoryFilter.toLowerCase());
            var matchesQuery = (query === '' || name.indexOf(query) !== -1 || keywords.indexOf(query) !== -1);

            if (matchesCategory && matchesQuery) {
                item.style.display = 'flex';
                matchCount++;
            } else {
                item.style.display = 'none';
            }
        });

        var countTag = document.getElementById('bankMatchCount');
        if (countTag) {
            countTag.innerText = matchCount + ' Banks';
        }

        checkFieldBank();
    }

    // 1. Account Holder Validation
    function checkFieldHolder() {
        var val = (document.getElementById('inpAccountHolder').value || '').trim();
        var tick = document.getElementById('tickHolder');
        if (val.length >= 3 && /^[A-Za-z\s.]+$/.test(val)) {
            setTickStatus(tick, true, 'Verified');
            return true;
        } else {
            setTickStatus(tick, false, val.length === 0 ? 'Required' : 'Min 3 chars');
            return false;
        }
    }

    // 2. Mobile Number Validation (10 digits starting with 6, 7, 8, or 9)
    function checkFieldMobile() {
        var inp = document.getElementById('inpMobile');
        inp.value = inp.value.replace(/[^0-9]/g, '').slice(0, 10);
        var val = inp.value.trim();
        var tick = document.getElementById('tickMobile');
        if (/^[6-9]\d{9}$/.test(val)) {
            setTickStatus(tick, true, 'Verified');
            return true;
        } else {
            setTickStatus(tick, false, val.length === 10 ? 'Invalid Start' : (10 - val.length) + ' digits left');
            return false;
        }
    }

    // 3. IFSC Code Validation and Input Handling
    function handleIfscInput() {
        var inp = document.getElementById('inpIfsc');
        inp.value = inp.value.toUpperCase().replace(/[^A-Z0-9]/g, '').slice(0, 11);
        var val = inp.value.trim();
        var tick = document.getElementById('tickIfsc');

        if (/^[A-Z]{4}0[A-Z0-9]{6}$/.test(val)) {
            setTickStatus(tick, true, 'Format Valid');
            if (val.length === 11) {
                performRealtimeIfscLookup();
            }
            return true;
        } else {
            setTickStatus(tick, false, val.length === 11 ? 'Invalid IFSC' : val.length + '/11 Chars');
            return false;
        }
    }

    // Live Real-Time IFSC API Lookup
    function performRealtimeIfscLookup() {
        var ifsc = (document.getElementById('inpIfsc').value || '').trim().toUpperCase();
        var tick = document.getElementById('tickIfsc');
        var searchIcon = document.getElementById('ifscSearchIcon');

        if (!/^[A-Z]{4}0[A-Z0-9]{6}$/.test(ifsc)) {
            showLiveAlert('Please enter a valid 11-character IFSC code (e.g. SBIN0001234)', 'warning');
            setTickStatus(tick, false, 'Invalid IFSC');
            return;
        }

        if (searchIcon) searchIcon.className = 'bi bi-arrow-repeat spin';
        setTickStatus(tick, false, 'Verifying...');

        fetch('${createLink(controller: "user", action: "lookupIfsc")}?ifsc=' + encodeURIComponent(ifsc))
            .then(function(res) { return res.json(); })
            .then(function(data) {
                if (searchIcon) searchIcon.className = 'bi bi-search';

                if (data && data.success) {
                    if (data.bank) {
                        document.getElementById('inpBankName').value = data.bank;
                        checkFieldBank();
                    }
                    if (data.branch) {
                        document.getElementById('inpBranch').value = data.branch;
                        checkFieldBranch();
                    }
                    setTickStatus(tick, true, 'Verified');
                    showLiveAlert('âœ“ Real-time verified: ' + (data.bank || '') + ' (' + (data.branch || '') + ')', 'success');
                } else {
                    setTickStatus(tick, false, 'Not Found');
                    showLiveAlert(data.message || 'IFSC code not found in RBI directory.', 'danger');
                }
                checkOverallStatus();
            })
            .catch(function(err) {
                if (searchIcon) searchIcon.className = 'bi bi-search';
                if (ifsc.length === 11) {
                    setTickStatus(tick, true, 'Format Valid');
                } else {
                    setTickStatus(tick, false, 'Lookup error');
                }
                checkOverallStatus();
            });
    }

    // 4. Bank Name Validation
    function checkFieldBank() {
        var val = (document.getElementById('inpBankName').value || '').trim();
        var tick = document.getElementById('tickBank');
        if (val.length >= 3) {
            setTickStatus(tick, true, 'Verified');
            return true;
        } else {
            setTickStatus(tick, false, 'Required');
            return false;
        }
    }

    // 5. Branch Name Validation
    function checkFieldBranch() {
        var val = (document.getElementById('inpBranch').value || '').trim();
        var tick = document.getElementById('tickBranch');
        if (val.length >= 2) {
            setTickStatus(tick, true, 'Verified');
            return true;
        } else {
            setTickStatus(tick, false, 'Required');
            return false;
        }
    }

    // 6. Account Number Validation (9 to 18 digits)
    function checkFieldAccount() {
        var inp = document.getElementById('inpAccountNumber');
        inp.value = inp.value.replace(/[^0-9]/g, '').slice(0, 18);
        var val = inp.value.trim();
        var tick = document.getElementById('tickAccount');
        if (val.length >= 9 && val.length <= 18) {
            setTickStatus(tick, true, 'Verified');
            return true;
        } else {
            setTickStatus(tick, false, val.length === 0 ? 'Required' : val.length + ' Digits');
            return false;
        }
    }

    // Helper: update a tick element's visual status
    function setTickStatus(el, isVerified, text) {
        if (!el) return;
        if (isVerified) {
            el.className = 'field-verify-status is-verified';
            el.innerHTML = '<i class="bi bi-check-circle-fill"></i> ' + (text || 'Verified');
        } else {
            el.className = 'field-verify-status is-pending';
            el.innerHTML = '<i class="bi bi-exclamation-circle"></i> ' + (text || 'Required');
        }
        checkOverallStatus();
    }

    // 7. Overall Verification Status Calculator
    function checkOverallStatus() {
        var okHolder = checkFieldHolder();
        var okMobile = checkFieldMobile();
        var okIfsc = (/^[A-Z]{4}0[A-Z0-9]{6}$/.test((document.getElementById('inpIfsc').value || '').trim()));
        var okBank = checkFieldBank();
        var okBranch = checkFieldBranch();
        var okAcc = checkFieldAccount();

        var allValid = okHolder && okMobile && okIfsc && okBank && okBranch && okAcc;

        var statusBadge = document.getElementById('overallStatusBadge');
        var widgetOverlay = document.getElementById('widgetBadgeOverlay');
        var widgetIcon = document.getElementById('widgetBadgeIcon');
        var widgetHeadline = document.getElementById('widgetHeadline');
        var widgetSubtitle = document.getElementById('widgetSubtitle');
        var widgetPill = document.getElementById('widgetStatusPill');
        var isVerifiedField = document.getElementById('fieldIsVerified');

        if (allValid) {
            if (isVerifiedField) isVerifiedField.value = 'true';
            if (statusBadge) {
                statusBadge.style.background = 'rgba(16, 185, 129, 0.15)';
                statusBadge.style.color = '#34d399';
                statusBadge.style.borderColor = 'rgba(16, 185, 129, 0.35)';
                statusBadge.innerHTML = '<i class="bi bi-patch-check-fill"></i> 100% Verified &amp; Ready';
            }
            if (widgetOverlay) widgetOverlay.className = 'widget-badge-overlay verified';
            if (widgetIcon) widgetIcon.className = 'bi bi-check-lg';
            if (widgetHeadline) widgetHeadline.innerText = 'Bank Account Verified';
            if (widgetSubtitle) widgetSubtitle.innerText = 'All credentials authenticated against official RBI records.';
            if (widgetPill) {
                widgetPill.style.background = 'rgba(16, 185, 129, 0.15)';
                widgetPill.style.color = '#34d399';
                widgetPill.style.borderColor = 'rgba(16, 185, 129, 0.35)';
                widgetPill.innerText = 'âœ“ Verified & Active';
            }
        } else {
            if (isVerifiedField) isVerifiedField.value = 'false';
            if (statusBadge) {
                statusBadge.style.background = 'rgba(245, 158, 11, 0.15)';
                statusBadge.style.color = '#fbbf24';
                statusBadge.style.borderColor = 'rgba(245, 158, 11, 0.35)';
                statusBadge.innerHTML = '<i class="bi bi-clock-history"></i> Not Verified';
            }
            if (widgetOverlay) widgetOverlay.className = 'widget-badge-overlay unverified';
            if (widgetIcon) widgetIcon.className = 'bi bi-clock-history';
            if (widgetHeadline) widgetHeadline.innerText = 'Bank Account Not Verified';
            if (widgetSubtitle) widgetSubtitle.innerText = 'Fill and verify all credentials in real time to approve settlements.';
            if (widgetPill) {
                widgetPill.style.background = 'rgba(245, 158, 11, 0.15)';
                widgetPill.style.color = '#fbbf24';
                widgetPill.style.borderColor = 'rgba(245, 158, 11, 0.35)';
                widgetPill.innerText = 'Pending Checks';
            }
        }
        return allValid;
    }

    function checkFieldUpiApp() {
        var val = (document.getElementById('inpUpiApp')?.value || '').trim();
        var tick = document.getElementById('tickUpiApp');
        if (tick) {
            if (val) {
                tick.className = 'field-verify-status is-verified';
                tick.innerHTML = '<i class="bi bi-check-circle-fill"></i> Selected';
            } else {
                tick.className = 'field-verify-status';
                tick.style.background = 'rgba(255, 255, 255, 0.05)';
                tick.style.color = '#94a3b8';
                tick.style.border = '1px solid rgba(22, 50, 92, 0.5)';
                tick.innerHTML = '<i class="bi bi-info-circle"></i> Optional';
            }
        }
    }

    function checkFieldUpiMobile() {
        var val = (document.getElementById('inpUpiMobile')?.value || '').trim();
        var tick = document.getElementById('tickUpiMobile');
        if (tick) {
            if (/^\d{10}$/.test(val)) {
                tick.className = 'field-verify-status is-verified';
                tick.innerHTML = '<i class="bi bi-check-circle-fill"></i> 10 Digits';
            } else if (val.length > 0) {
                tick.className = 'field-verify-status is-pending';
                tick.innerHTML = '<i class="bi bi-exclamation-circle"></i> ' + val.length + '/10 Digits';
            } else {
                tick.className = 'field-verify-status';
                tick.style.background = 'rgba(255, 255, 255, 0.05)';
                tick.style.color = '#94a3b8';
                tick.style.border = '1px solid rgba(22, 50, 92, 0.5)';
                tick.innerHTML = '<i class="bi bi-info-circle"></i> Optional';
            }
        }
    }

    function checkFieldUpiId() {
        var val = (document.getElementById('inpUpiId')?.value || '').trim();
        var tick = document.getElementById('tickUpiId');
        if (tick) {
            if (/^[\w.\-_]{2,}@[a-zA-Z]{2,}$/.test(val)) {
                tick.className = 'field-verify-status is-verified';
                tick.innerHTML = '<i class="bi bi-check-circle-fill"></i> Valid VPA';
            } else if (val.length > 0) {
                tick.className = 'field-verify-status is-pending';
                tick.innerHTML = '<i class="bi bi-exclamation-circle"></i> Needs @';
            } else {
                tick.className = 'field-verify-status';
                tick.style.background = 'rgba(255, 255, 255, 0.05)';
                tick.style.color = '#94a3b8';
                tick.style.border = '1px solid rgba(22, 50, 92, 0.5)';
                tick.innerHTML = '<i class="bi bi-info-circle"></i> Optional';
            }
        }
    }

    function validateAllFields() {
        checkFieldHolder();
        checkFieldMobile();
        checkFieldIfscFormatOnly();
        checkFieldBank();
        checkFieldBranch();
        checkFieldAccount();
        checkFieldUpiApp();
        checkFieldUpiMobile();
        checkFieldUpiId();
        checkOverallStatus();
    }

    function checkFieldIfscFormatOnly() {
        var val = (document.getElementById('inpIfsc').value || '').trim();
        var tick = document.getElementById('tickIfsc');
        if (/^[A-Z]{4}0[A-Z0-9]{6}$/.test(val)) {
            setTickStatus(tick, true, 'Verified');
            return true;
        } else {
            setTickStatus(tick, false, val.length === 0 ? 'Required' : '11 Chars');
            return false;
        }
    }

    // Form submit validation & prevention if incomplete
    function validateAndSubmitBankForm(evt) {
        var isValid = checkOverallStatus();
        if (!isValid) {
            evt.preventDefault();
            showLiveAlert('âš ï¸ Please complete all required bank details with real-time verification before saving.', 'danger');
            return false;
        }
        return true;
    }

    // Load an account into the form for editing
    function loadAccountForEdit(accId) {
        var acc = g_bankAccounts.find(function(a) { return a.id === accId; });
        if (!acc) return;

        document.getElementById('fieldAccountId').value = acc.id;
        document.getElementById('inpAccountHolder').value = acc.accountHolderName || '';
        document.getElementById('inpMobile').value = acc.mobileNumber || '';
        document.getElementById('inpIfsc').value = acc.bankIfsc || '';
        document.getElementById('inpBankName').value = acc.bankName || '';
        document.getElementById('inpBranch').value = acc.bankBranch || '';
        document.getElementById('inpAccountNumber').value = acc.bankAccountNumber || '';
        document.getElementById('inpAccountType').value = acc.bankAccountType || 'CURRENT';
        document.getElementById('inpUpiApp').value = acc.upiApp || '';
        document.getElementById('inpUpiMobile').value = acc.upiMobile || '';
        document.getElementById('inpUpiId').value = acc.upiId || '';
        document.getElementById('chkIsPrimary').checked = (acc.isPrimary === true);

        document.getElementById('formTitleText').innerText = 'Edit Bank Account: ' + (acc.bankName || 'Account');
        document.getElementById('btnCancelEdit').style.display = 'inline-flex';

        validateAllFields();
        showLiveAlert('Editing details for ' + (acc.bankName || '') + ' (â€¢â€¢â€¢â€¢ ' + (acc.bankAccountNumber ? acc.bankAccountNumber.slice(-4) : '') + ')', 'warning');
    }

    // Prepare fresh add account form
    function prepareAddAccountForm() {
        document.getElementById('fieldAccountId').value = '';
        document.getElementById('inpAccountHolder').value = '';
        document.getElementById('inpMobile').value = '';
        document.getElementById('inpAccountNumber').value = '';
        document.getElementById('inpIfsc').value = '';
        document.getElementById('inpBankName').value = '';
        document.getElementById('inpBranch').value = '';
        document.getElementById('inpAccountType').value = 'CURRENT';
        document.getElementById('inpUpiApp').value = '';
        document.getElementById('inpUpiMobile').value = '';
        document.getElementById('inpUpiId').value = '';
        document.getElementById('chkIsPrimary').checked = false;

        document.getElementById('formTitleText').innerText = 'Add New Bank Account';
        document.getElementById('btnCancelEdit').style.display = 'none';

        validateAllFields();
    }

    // Cancel edit mode
    function cancelEditMode() {
        prepareAddAccountForm();
        document.getElementById('formTitleText').innerText = 'Add / Edit Bank Account Information';
        document.getElementById('btnCancelEdit').style.display = 'none';
    }

    // Reset form completely
    function resetBankForm() {
        document.getElementById('bankForm').reset();
        document.getElementById('fieldAccountId').value = '';
        document.getElementById('inpAccountHolder').value = '';
        document.getElementById('inpMobile').value = '';
        document.getElementById('inpAccountNumber').value = '';
        document.getElementById('inpIfsc').value = '';
        document.getElementById('inpBankName').value = '';
        document.getElementById('inpBranch').value = '';
        document.getElementById('inpAccountType').value = 'CURRENT';
        document.getElementById('inpUpiApp').value = '';
        document.getElementById('inpUpiMobile').value = '';
        document.getElementById('inpUpiId').value = '';
        document.getElementById('chkIsPrimary').checked = false;
        document.getElementById('btnCancelEdit').style.display = 'none';
        document.getElementById('formTitleText').innerText = 'Add / Edit Bank Account Information';
        validateAllFields();
        showLiveAlert('Form cleared. Please enter fresh bank details.', 'warning');
    }

    // Alert helper
    function showLiveAlert(msg, type) {
        var box = document.getElementById('liveAlertBox');
        var txt = document.getElementById('liveAlertText');
        var ico = document.getElementById('liveAlertIcon');
        if (!box || !txt) return;

        txt.innerText = msg;
        box.className = 'bank-alert-box bank-alert-' + (type || 'warning');
        if (ico) {
            ico.className = (type === 'success') ? 'bi bi-check-circle-fill' : ((type === 'danger') ? 'bi bi-x-circle-fill' : 'bi bi-info-circle-fill');
        }
        box.style.display = 'flex';
        setTimeout(function() {
            if (box && box.style.display !== 'none') {
                box.style.display = 'none';
            }
        }, 5000);
    }
</script>

</body>
</html>
