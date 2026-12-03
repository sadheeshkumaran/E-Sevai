<!doctype html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>About Us | E-Sevai Portal</title>
    <style>
        .info-page-container {
            max-width: 1100px;
            margin: 24px auto 48px;
            padding: 0 20px;
        }

        .back-nav-bar {
            margin-bottom: 20px;
        }

        .info-hero-card {
            background: linear-gradient(135deg, #091a33 0%, #1e3a8a 100%);
            border: 1px solid #16325c;
            border-radius: 16px;
            padding: 36px 40px;
            color: #ffffff;
            margin-bottom: 32px;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.4);
        }

        .info-hero-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: rgba(37, 99, 235, 0.25);
            border: 1px solid rgba(59, 130, 246, 0.4);
            color: #93c5fd;
            padding: 4px 12px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            margin-bottom: 14px;
        }

        .info-hero-card h1 {
            font-size: 28px;
            font-weight: 800;
            margin: 0 0 10px;
            color: #ffffff;
        }

        .info-hero-card p {
            font-size: 15px;
            color: #cbd5e1;
            margin: 0;
            max-width: 800px;
            line-height: 1.6;
        }

        .pillars-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 24px;
            margin-bottom: 32px;
        }

        .pillar-card {
            background: #0c1e38;
            border: 1px solid #16325c;
            border-radius: 14px;
            padding: 28px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.25);
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .pillar-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
        }

        .pillar-icon.blue { background: rgba(37, 99, 235, 0.2); color: #60a5fa; }
        .pillar-icon.green { background: rgba(16, 185, 129, 0.2); color: #34d399; }
        .pillar-icon.purple { background: rgba(139, 92, 246, 0.2); color: #a78bfa; }

        .pillar-card h3 {
            font-size: 18px;
            font-weight: 700;
            color: #ffffff;
            margin: 0;
        }

        .pillar-card p {
            font-size: 14px;
            color: #94a3b8;
            line-height: 1.6;
            margin: 0;
        }

        .standards-card {
            background: #0c1e38;
            border: 1px solid #16325c;
            border-radius: 14px;
            padding: 32px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.25);
        }

        .standards-card h2 {
            font-size: 20px;
            font-weight: 700;
            color: #ffffff;
            margin: 0 0 16px;
        }

        .standards-list {
            list-style: none;
            padding: 0;
            margin: 0;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 16px;
        }

        .standards-list li {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            font-size: 14px;
            color: #cbd5e1;
            line-height: 1.5;
        }

        .standards-list li i {
            color: #10b981;
            font-size: 18px;
            flex-shrink: 0;
            margin-top: 2px;
        }

        .standards-list li strong {
            color: #ffffff;
        }
    </style>
</head>
<body>

<div class="info-page-container">

    <!-- Go Back Navigation -->
    <div class="back-nav-bar">
        <a href="${session?.user ? createLink(uri: '/dashboard') : createLink(uri: '/')}" class="subpage-back-btn">
            <i class="bi bi-arrow-left"></i> ${session?.user ? 'Back to Dashboard' : 'Back to Home'}
        </a>
    </div>

    <!-- Hero Card -->
    <div class="info-hero-card">
        <div class="info-hero-badge">
            <i class="bi bi-shield-check"></i> Regulated Lending Network
        </div>
        <h1>About E-Sevai Portal</h1>
        <p>
            An integrated financial trust platform empowering certified E-Sevai Portals and institutions to maintain verified credit records, share authorized borrower risk alerts, and prevent bad debt through transparent, accountable data collaboration.
        </p>
    </div>

    <!-- Core Pillars Grid -->
    <div class="pillars-grid">
        <div class="pillar-card">
            <div class="pillar-icon blue">
                <i class="bi bi-person-badge-fill"></i>
            </div>
            <h3>Certified Lender Ecosystem</h3>
            <p>
                Only authenticated financial lenders with validated business registrations are granted access, ensuring a high-trust peer environment for credit verification and defaulter alerts.
            </p>
        </div>

        <div class="pillar-card">
            <div class="pillar-icon green">
                <i class="bi bi-shield-lock-fill"></i>
            </div>
            <h3>Aadhaar & KYC Compliance</h3>
            <p>
                Borrower identity records, PAN, and identity proofs are managed under strict data privacy regulations, preventing identity duplication and unrecorded debt exposure.
            </p>
        </div>

        <div class="pillar-card">
            <div class="pillar-icon purple">
                <i class="bi bi-diagram-3-fill"></i>
            </div>
            <h3>Cross-Lender Defaulter Network</h3>
            <p>
                Real-time multi-lender search capabilities alert institutions if an untraceable or defaulting borrower attempts to seek additional capital from peer lending channels.
            </p>
        </div>
    </div>

    <!-- Standards & Governance -->
    <div class="standards-card">
        <h2>Institutional Standards & Operational Principles</h2>
        <ul class="standards-list">
            <li>
                <i class="bi bi-check-circle-fill"></i>
                <span><strong>Immutable Audit Trails:</strong> Every record submission, status update, and search action is logged with IP and actor details for legal compliance.</span>
            </li>
            <li>
                <i class="bi bi-check-circle-fill"></i>
                <span><strong>Two-Way Verification:</strong> Default reports undergo administrative verification with supported promissory documents and KYC attachments before active flagging.</span>
            </li>
            <li>
                <i class="bi bi-check-circle-fill"></i>
                <span><strong>Mediation & Resolution Tracking:</strong> Borrowers who settle their dues have their records systematically updated to Resolved status to restore credit integrity.</span>
            </li>
            <li>
                <i class="bi bi-check-circle-fill"></i>
                <span><strong>Role-Based Privilege Management:</strong> Granular control over who can create, edit, or inspect sensitive compliance and loan transaction records.</span>
            </li>
        </ul>
    </div>

</div>

</body>
</html>

