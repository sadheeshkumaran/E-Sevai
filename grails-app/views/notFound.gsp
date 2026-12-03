<!doctype html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Service Unavailable | E-Sevai Portal</title>
</head>
<body>

<div class="fullwidth-page-wrap" style="display: flex; align-items: center; justify-content: center; min-height: calc(100vh - 120px); padding: 24px;">
    <div style="background: white; width: 95%; max-width: 720px; padding: 48px 40px; border-radius: 20px; border: 1px solid #e2e8f0; box-shadow: 0 12px 36px rgba(15, 23, 42, 0.06); text-align: center;">
        
        <!-- Flipkart / Amazon style friendly maintenance icon -->
        <div style="width: 80px; height: 80px; margin: 0 auto 24px; border-radius: 50%; background: #eff6ff; display: flex; align-items: center; justify-content: center; color: #2563eb; font-size: 38px; box-shadow: 0 4px 16px rgba(37, 99, 235, 0.12);">
            <i class="bi bi-compass"></i>
        </div>

        <span style="display: inline-block; background: #f1f5f9; color: #475569; font-size: 12px; font-weight: 700; padding: 4px 14px; border-radius: 20px; margin-bottom: 12px; letter-spacing: 0.5px;">
            SYSTEM NOTICE â€¢ SERVICE TEMPORARILY UNAVAILABLE
        </span>

        <h2 style="font-size: 26px; font-weight: 800; color: #0f172a; margin: 0 0 12px;">Looking for Something?</h2>

        <p style="font-size: 15px; color: #64748b; line-height: 1.6; max-width: 540px; margin: 0 auto 24px;">
            The requested portal link or page is currently undergoing scheduled optimization, moved, or temporarily offline. Don't worryâ€”all existing loan records and borrower data remain completely safe and secure.
        </p>

        <!-- Reference Incident Box -->
        <div style="background: #f8fafc; border: 1px dashed #cbd5e1; border-radius: 12px; padding: 12px 20px; display: inline-flex; align-items: center; gap: 16px; margin-bottom: 28px; font-size: 13px;">
            <div style="color: #64748b;">Incident Tracking Reference:</div>
            <code style="background: #e2e8f0; color: #1e293b; padding: 4px 10px; border-radius: 6px; font-weight: 700; font-family: monospace;">REF-SYS-${new java.text.SimpleDateFormat('yyMMdd').format(new Date())}-${String.format('%04d', new Random().nextInt(10000))}</code>
        </div>

        <!-- Navigation Recovery Buttons -->
        <div style="display: flex; gap: 14px; justify-content: center; flex-wrap: wrap;">
            <a href="${createLink(uri: '/')}" style="background: #2563eb; color: white; padding: 12px 26px; border-radius: 10px; font-size: 14px; font-weight: 700; text-decoration: none; display: inline-flex; align-items: center; gap: 8px; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.25);">
                <i class="bi bi-house-door-fill"></i> Return to Home
            </a>
            <a href="${createLink(controller: 'grievance', action: 'create')}" style="background: white; color: #0f172a; border: 1px solid #cbd5e1; padding: 12px 24px; border-radius: 10px; font-size: 14px; font-weight: 700; text-decoration: none; display: inline-flex; align-items: center; gap: 8px;">
                <i class="bi bi-file-earmark-plus-fill" style="color: #2563eb;"></i> File a Record
            </a>
            <a href="${createLink(uri: '/contact')}" style="background: white; color: #64748b; border: 1px solid #e2e8f0; padding: 12px 20px; border-radius: 10px; font-size: 14px; font-weight: 600; text-decoration: none; display: inline-flex; align-items: center; gap: 6px;">
                <i class="bi bi-headset"></i> Support Desk
            </a>
        </div>

    </div>
</div>

</body>
</html>

