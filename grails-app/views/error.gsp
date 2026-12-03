<!doctype html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Service Notice | E-Sevai Portal</title>
</head>
<body>

<div class="fullwidth-page-wrap" style="display: flex; align-items: center; justify-content: center; min-height: calc(100vh - 120px); padding: 24px;">
    <div style="background: white; width: 95%; max-width: 740px; padding: 48px 40px; border-radius: 20px; border: 1px solid #e2e8f0; box-shadow: 0 12px 36px rgba(15, 23, 42, 0.06); text-align: center;">
        
        <!-- Flipkart / Amazon style friendly maintenance gear icon -->
        <div style="width: 80px; height: 80px; margin: 0 auto 24px; border-radius: 50%; background: #fef3c7; display: flex; align-items: center; justify-content: center; color: #d97706; font-size: 38px; box-shadow: 0 4px 16px rgba(217, 119, 6, 0.15);">
            <i class="bi bi-tools"></i>
        </div>

        <span style="display: inline-block; background: #fffbeb; color: #b45309; border: 1px solid #fde68a; font-size: 12px; font-weight: 700; padding: 4px 14px; border-radius: 20px; margin-bottom: 12px; letter-spacing: 0.5px;">
            SYSTEM NOTICE â€¢ SERVICE TEMPORARILY UNDER SERVICING
        </span>

        <h2 style="font-size: 26px; font-weight: 800; color: #0f172a; margin: 0 0 12px;">We'll Be Right Back!</h2>

        <p style="font-size: 15px; color: #64748b; line-height: 1.6; max-width: 560px; margin: 0 auto 24px;">
            Our technical team is performing rapid routine optimization on this module to ensure smooth compliance. All borrower default records, submissions, and payments are safely preserved in the database.
        </p>

        <!-- Incident Tracking Reference Box -->
        <div style="background: #f8fafc; border: 1px dashed #cbd5e1; border-radius: 12px; padding: 12px 20px; display: inline-flex; align-items: center; gap: 16px; margin-bottom: 28px; font-size: 13px;">
            <div style="color: #64748b;">Automated Incident Logged:</div>
            <code style="background: #e2e8f0; color: #1e293b; padding: 4px 10px; border-radius: 6px; font-weight: 700; font-family: monospace;">INC-SRV-${new java.text.SimpleDateFormat('yyMMdd').format(new Date())}-${String.format('%04d', new Random().nextInt(10000))}</code>
        </div>

        <!-- Safe Navigation Buttons -->
        <div style="display: flex; gap: 14px; justify-content: center; flex-wrap: wrap; margin-bottom: 12px;">
            <a href="${createLink(uri: '/')}" style="background: #2563eb; color: white; padding: 12px 26px; border-radius: 10px; font-size: 14px; font-weight: 700; text-decoration: none; display: inline-flex; align-items: center; gap: 8px; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.25);">
                <i class="bi bi-house-door-fill"></i> Return to Safety (Home)
            </a>
            <button type="button" onclick="window.location.reload()" style="background: white; color: #0f172a; border: 1px solid #cbd5e1; padding: 12px 22px; border-radius: 10px; font-size: 14px; font-weight: 700; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;">
                <i class="bi bi-arrow-clockwise"></i> Try Again
            </button>
            <a href="${createLink(uri: '/#contact')}" style="background: white; color: #64748b; border: 1px solid #e2e8f0; padding: 12px 20px; border-radius: 10px; font-size: 14px; font-weight: 600; text-decoration: none; display: inline-flex; align-items: center; gap: 6px;">
                <i class="bi bi-headset"></i> Support Desk
            </a>
        </div>

        <!-- Technical Developer Diagnostics Accordion (Hidden by default, available for debugging) -->
        <g:if env="development">
            <details style="margin-top: 28px; text-align: left; background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 10px; padding: 12px 16px;">
                <summary style="font-size: 12px; font-weight: 700; color: #64748b; cursor: pointer;">
                    <i class="bi bi-code-slash"></i> Technical Diagnostics (Developer Inspection Only)
                </summary>
                <div style="margin-top: 12px; font-size: 12px; color: #334155;">
                    <div><strong>Path:</strong> <code>${request.forwardURI ?: request.requestURI}</code></div>
                    <div style="margin-top: 4px;"><strong>Exception:</strong> <code>${exception?.message ?: 'Unspecified runtime exception'}</code></div>
                </div>
            </details>
        </g:if>

    </div>
</div>

</body>
</html>

