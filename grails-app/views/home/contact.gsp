<!doctype html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Contact Support | E-Sevai Portal</title>
    <style>
        .contact-page-container {
            max-width: 1100px;
            margin: 8px auto 16px;
            padding: 0 20px;
        }

        .back-nav-bar {
            margin-bottom: 10px;
        }

        .contact-layout-grid {
            display: grid;
            grid-template-columns: 1fr 1.3fr;
            gap: 24px;
        }

        @media (max-width: 860px) {
            .contact-layout-grid {
                grid-template-columns: 1fr;
            }
        }

        .contact-info-panel {
            background: linear-gradient(135deg, #091a33 0%, #1e3a8a 100%);
            border: 1px solid #16325c;
            border-radius: 16px;
            padding: 24px 26px;
            color: #ffffff;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.4);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .contact-info-panel h2 {
            font-size: 22px;
            font-weight: 800;
            margin: 0 0 8px;
            color: #ffffff;
        }

        .contact-info-panel p {
            font-size: 13.5px;
            color: #cbd5e1;
            line-height: 1.5;
            margin: 0 0 16px;
        }

        .contact-item-row {
            display: flex;
            align-items: flex-start;
            gap: 14px;
            margin-bottom: 14px;
        }

        .contact-item-icon {
            width: 38px;
            height: 38px;
            border-radius: 8px;
            background: rgba(37, 99, 235, 0.25);
            border: 1px solid rgba(59, 130, 246, 0.3);
            color: #60a5fa;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            flex-shrink: 0;
        }

        .contact-item-label {
            font-size: 11.5px;
            color: #94a3b8;
            text-transform: uppercase;
            font-weight: 700;
            letter-spacing: 0.5px;
            margin-bottom: 2px;
        }

        .contact-item-val {
            font-size: 13.5px;
            font-weight: 600;
            color: #ffffff;
        }

        .contact-form-card {
            background: #0c1e38;
            border: 1px solid #16325c;
            border-radius: 16px;
            padding: 24px 28px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.35);
        }

        .contact-form-card h2 {
            font-size: 20px;
            font-weight: 700;
            color: #ffffff;
            margin: 0 0 4px;
        }

        .contact-form-card p {
            font-size: 13px;
            color: #94a3b8;
            margin: 0 0 16px;
        }

        .form-group-field {
            margin-bottom: 12px;
        }

        .form-group-field label {
            display: block;
            font-size: 12.5px;
            font-weight: 700;
            color: #cbd5e1;
            margin-bottom: 6px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .form-control-input {
            width: 100%;
            padding: 10px 14px;
            font-size: 14px;
            color: #ffffff;
            background: #071324;
            border: 1.5px solid #16325c;
            border-radius: 8px;
            outline: none;
            transition: all 0.2s ease;
            box-sizing: border-box;
        }

        .form-control-input:focus {
            border-color: #3b82f6;
            background: #091a33;
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.25);
        }

        .btn-send-message {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            width: 100%;
            padding: 12px 24px;
            font-size: 14.5px;
            font-weight: 700;
            color: #ffffff;
            background: linear-gradient(135deg, #1e40af 0%, #2563eb 100%);
            border: none;
            border-radius: 8px;
            cursor: pointer;
            box-shadow: 0 4px 14px rgba(37, 99, 235, 0.35);
            transition: all 0.2s ease;
        }

        .btn-send-message:hover {
            background: linear-gradient(135deg, #1d4ed8 0%, #3b82f6 100%);
            box-shadow: 0 6px 18px rgba(37, 99, 235, 0.5);
        }
    </style>
</head>
<body>

<div class="contact-page-container">

    <!-- Go Back Navigation -->
    <div class="back-nav-bar">
        <a href="${session?.user ? createLink(uri: '/dashboard') : createLink(uri: '/')}" class="subpage-back-btn">
            <i class="bi bi-arrow-left"></i> ${session?.user ? 'Back to Dashboard' : 'Back to Home'}
        </a>
    </div>

    <div class="contact-layout-grid">

        <!-- Contact Information Panel -->
        <div class="contact-info-panel">
            <div>
                <h2>Get in Touch</h2>
                <p>Have inquiries regarding E-Sevai Portal onboarding, borrower record verification, or technical support? Our operational desk is ready to assist you.</p>

                <div class="contact-item-row">
                    <div class="contact-item-icon">
                        <i class="bi bi-geo-alt-fill"></i>
                    </div>
                    <div>
                        <div class="contact-item-label">Central Operations Office</div>
                        <div class="contact-item-val">Sathya Technologies Platform Center<br/>Chennai, Tamil Nadu, India</div>
                    </div>
                </div>

                <div class="contact-item-row">
                    <div class="contact-item-icon">
                        <i class="bi bi-telephone-fill"></i>
                    </div>
                    <div>
                        <div class="contact-item-label">Helpline Support</div>
                        <div class="contact-item-val">+91 98765 43210 / +91 44 2828 0000</div>
                    </div>
                </div>

                <div class="contact-item-row">
                    <div class="contact-item-icon">
                        <i class="bi bi-envelope-fill"></i>
                    </div>
                    <div>
                        <div class="contact-item-label">Support Email</div>
                        <div class="contact-item-val">support@sathyatech.com</div>
                    </div>
                </div>

                <div class="contact-item-row">
                    <div class="contact-item-icon">
                        <i class="bi bi-clock-fill"></i>
                    </div>
                    <div>
                        <div class="contact-item-label">Help Desk Working Hours</div>
                        <div class="contact-item-val">Monday - Saturday: 9:00 AM - 6:30 PM</div>
                    </div>
                </div>
            </div>

            <div style="font-size: 12px; color: #94a3b8; border-top: 1px solid rgba(255,255,255,0.15); padding-top: 16px;">
                Verified E-Sevai Portal Regulatory Dispute Redressal Cell.
            </div>
        </div>

        <!-- Contact Form -->
        <div class="contact-form-card">
            <h2>Send Us a Message</h2>
            <p>Fill out the form below and an officer will reach out within 1 business day.</p>

            <form onsubmit="event.preventDefault(); alert('Thank you! Your message has been received. Our helpdesk team will respond promptly.'); this.reset();">
                <div class="form-group-field">
                    <label for="contactFullName">Your Full Name *</label>
                    <input type="text" id="contactFullName" required class="form-control-input" placeholder="e.g. Ramesh Kumar"/>
                </div>

                <div class="form-group-field">
                    <label for="contactEmail">Registered Email / Mobile *</label>
                    <input type="text" id="contactEmail" required class="form-control-input" placeholder="e.g. lender@apex.com or 9876543210"/>
                </div>

                <div class="form-group-field">
                    <label for="contactSubject">Inquiry Category *</label>
                    <select id="contactSubject" class="form-control-input" required>
                        <option value="">-- Select Category --</option>
                        <option value="ONBOARDING">Lender Account Registration</option>
                        <option value="VERIFICATION">Borrower Record Verification</option>
                        <option value="COMPLIANCE">Regulatory & KYC Inquiry</option>
                        <option value="TECHNICAL">Technical Portal Support</option>
                    </select>
                </div>

                <div class="form-group-field">
                    <label for="contactMessage">Message / Details *</label>
                    <textarea id="contactMessage" rows="3" required class="form-control-input" placeholder="Describe your question or issue in detail..."></textarea>
                </div>

                <button type="submit" class="btn-send-message">
                    <i class="bi bi-send-fill"></i> Send Message
                </button>
            </form>
        </div>

    </div>

</div>

</body>
</html>

