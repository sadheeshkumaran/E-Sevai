<!doctype html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Complete Profile | E-Sevai Portal</title>
    <style>
        .wizard-wrap {
            max-width: 820px;
            margin: 20px auto 100px auto;
            background: #ffffff;
            border-radius: 14px;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.08);
            border: 1px solid #e2e8f0;
            overflow: visible;
        }
        .wizard-header {
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
            color: #ffffff;
            padding: 18px 28px;
            border-top-left-radius: 14px;
            border-top-right-radius: 14px;
        }
        .wizard-header h2 {
            margin: 0 0 4px 0;
            font-size: 20px;
            font-weight: 700;
        }
        .wizard-header p {
            margin: 0;
            color: #94a3b8;
            font-size: 13px;
        }
        .step-progress-bar {
            display: flex;
            background: #f8fafc;
            border-bottom: 1px solid #e2e8f0;
            padding: 10px 28px;
        }
        .step-indicator {
            flex: 1;
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            color: #94a3b8;
            font-weight: 600;
        }
        .step-indicator.active {
            color: #0284c7;
        }
        .step-indicator.completed {
            color: #16a34a;
        }
        .step-circle {
            width: 26px;
            height: 26px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            background: #e2e8f0;
            color: #64748b;
        }
        .step-indicator.active .step-circle {
            background: #0284c7;
            color: #ffffff;
        }
        .step-indicator.completed .step-circle {
            background: #16a34a;
            color: #ffffff;
        }
        .wizard-body {
            padding: 22px 28px 28px 28px;
        }
        .form-section-title {
            font-size: 15px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        .role-cards-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 12px;
            margin-bottom: 16px;
        }
        .role-card {
            border: 2px solid #e2e8f0;
            border-radius: 10px;
            padding: 12px 10px;
            text-align: center;
            cursor: pointer;
            transition: all 0.2s ease;
            position: relative;
        }
        .role-card:hover {
            border-color: #93c5fd;
            background: #f8fafc;
        }
        .role-card.selected {
            border-color: #0284c7;
            background: #f0f9ff;
            box-shadow: 0 4px 12px rgba(2, 132, 199, 0.12);
        }
        .role-card .role-icon {
            width: 36px;
            height: 36px;
            border-radius: 8px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            margin-bottom: 6px;
        }
        .role-card.role-lender .role-icon { background: #dbeafe; color: #1d4ed8; }
        .role-card.role-borrower .role-icon { background: #dcfce7; color: #15803d; }
        .role-card.role-both .role-icon { background: #f3e8ff; color: #7e22ce; }
        .role-card h4 {
            margin: 0 0 2px 0;
            font-size: 13.5px;
            font-weight: 700;
            color: #0f172a;
        }
        .role-card p {
            margin: 0;
            font-size: 11px;
            color: #64748b;
            line-height: 1.3;
        }
        .grid-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
            margin-bottom: 10px;
        }
        .grid-3 {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: 14px;
            margin-bottom: 10px;
        }
        .field-group {
            margin-bottom: 12px;
        }
        .field-group label {
            display: block;
            font-size: 12.5px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 4px;
        }
        .field-group input, .field-group select, .field-group textarea {
            width: 100%;
            height: 40px;
            padding: 6px 10px;
            border: 1.5px solid #cbd5e1;
            border-radius: 7px;
            font-size: 13.5px;
            color: #0f172a;
            outline: none;
            box-sizing: border-box;
            background: #ffffff;
        }
        .field-group textarea {
            height: 70px;
            resize: vertical;
        }
        .field-group input:focus, .field-group select:focus, .field-group textarea:focus {
            border-color: #0284c7;
            box-shadow: 0 0 0 3px rgba(2, 132, 199, 0.12);
        }
        .wizard-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 20px;
            padding-top: 16px;
            border-top: 1px solid #e2e8f0;
        }
        .btn-wizard {
            height: 40px;
            padding: 0 20px;
            border-radius: 7px;
            font-size: 13.5px;
            font-weight: 600;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            border: none;
            transition: all 0.2s;
        }
        .btn-clear {
            background: #f8fafc;
            color: #64748b;
            border: 1.5px solid #cbd5e1;
        }
        .btn-clear:hover {
            background: #fef2f2;
            color: #ef4444;
            border-color: #fca5a5;
        }
        .btn-prev {
            background: #f1f5f9;
            color: #475569;
        }
        .btn-prev:hover {
            background: #e2e8f0;
        }
        .btn-next {
            background: #0284c7;
            color: #ffffff;
        }
        .btn-next:hover {
            background: #0369a1;
        }
        .btn-finish {
            background: #16a34a;
            color: #ffffff;
        }
        .btn-finish:hover {
            background: #15803d;
        }
        .step-content {
            display: none;
        }
        .step-content.active {
            display: block;
        }
    </style>
</head>
<body>

<div class="wizard-wrap">
    <div class="wizard-header">
        <h2>Complete Your Profile</h2>
        <p>Set up your account details and role to unlock your tailored GMS dashboard and grievance facilities.</p>
    </div>

    <!-- Step Progress Bar -->
    <div class="step-progress-bar">
        <div class="step-indicator active" id="ind1">
            <div class="step-circle">1</div>
            <span>Basic &amp; Role</span>
        </div>
        <div class="step-indicator" id="ind2">
            <div class="step-circle">2</div>
            <span id="step2IndicatorLabel">${(user?.userType == 'BORROWER' || session.isBorrower) ? 'Personal &amp; Employment' : 'Business Details'}</span>
        </div>
        <div class="step-indicator" id="ind3">
            <div class="step-circle">3</div>
            <span>Verification &amp; Submit</span>
        </div>
    </div>

    <div class="wizard-body">
        <g:if test="${flash.error}">
            <div style="padding: 10px 14px; background: #fef2f2; border: 1px solid #fecaca; border-radius: 8px; color: #991b1b; font-size: 13px; margin-bottom: 16px;">
                <i class="bi bi-exclamation-circle"></i> ${flash.error}
            </div>
        </g:if>

        <g:form controller="user" action="saveProfileWizard" method="POST" id="wizardForm">
            <!-- Hidden field for Selected Role -->
            <input type="hidden" name="userType" id="selectedUserType" value="${(user?.userType == 'BORROWER' || session.isBorrower) ? 'BORROWER' : 'LENDER'}"/>

            <!-- ================= STEP 1: Basic Info & Role ================= -->
            <div class="step-content active" id="stepContent1">
                <div class="form-section-title">
                    <i class="bi bi-person-badge" style="color: #0284c7;"></i>
                    <span>1. Choose Your Account Role</span>
                </div>

                <div class="role-cards-grid">
                    <div class="role-card role-lender ${(user?.userType == 'BORROWER' || session.isBorrower) ? '' : 'selected'}" onclick="selectRole('LENDER', this)">
                        <div class="role-icon"><i class="bi bi-bank"></i></div>
                        <h4>E-Sevai Portal</h4>
                        <p>I lend funds to borrowers and track repayments.</p>
                    </div>

                    <div class="role-card role-borrower ${(user?.userType == 'BORROWER' || session.isBorrower) ? 'selected' : ''}" onclick="selectRole('BORROWER', this)">
                        <div class="role-icon"><i class="bi bi-person-check"></i></div>
                        <h4>Borrower</h4>
                        <p>I borrow loans, make repayments &amp; resolve disputes.</p>
                    </div>

                    <div class="role-card role-both" onclick="selectRole('BOTH', this)">
                        <div class="role-icon"><i class="bi bi-arrow-left-right"></i></div>
                        <h4>Both (Dual Role)</h4>
                        <p>I actively engage in both lending &amp; borrowing.</p>
                    </div>
                </div>

                <div class="form-section-title" style="margin-top: 16px;">
                    <i class="bi bi-person" style="color: #0284c7;"></i>
                    <span>Personal Details</span>
                </div>

                <div class="grid-2">
                    <div class="field-group">
                        <label>Full Name *</label>
                        <input type="text" name="fullName" id="fullName" value="${user?.fullName ?: ''}" placeholder="e.g. Ramesh Kumar" required/>
                    </div>
                    <div class="field-group">
                        <label>Mobile Number *</label>
                        <input type="tel" name="mobile" id="mobile" value="${user?.mobile ?: ''}" placeholder="10-digit mobile" maxlength="10" required/>
                    </div>
                </div>

                <div class="grid-2">
                    <div class="field-group">
                        <label>Gender</label>
                        <select name="gender" id="gender">
                            <option value="">Select Gender</option>
                            <option value="MALE">Male</option>
                            <option value="FEMALE">Female</option>
                            <option value="OTHER">Other</option>
                        </select>
                    </div>
                    <div class="field-group">
                        <label>City *</label>
                        <input type="text" name="city" id="city" value="${user?.city ?: ''}" placeholder="e.g. Chennai" required/>
                    </div>
                </div>

                <div class="wizard-footer">
                    <button type="button" class="btn-wizard btn-clear" onclick="clearStep1()">
                        <i class="bi bi-x-circle"></i>
                        <span>Clear</span>
                    </button>
                    <button type="button" class="btn-wizard btn-next" onclick="goToStep(2)">
                        <span id="btnNext1Label">${(user?.userType == 'BORROWER' || session.isBorrower) ? 'Next: Profile Details' : 'Next: Business Details'}</span>
                        <i class="bi bi-arrow-right"></i>
                    </button>
                </div>
            </div>

            <!-- ================= STEP 2: Business / Financial Details ================= -->
            <div class="step-content" id="stepContent2">
                <!-- Lender Section -->
                <div id="lenderSection">
                    <div class="form-section-title">
                        <i class="bi bi-building" style="color: #0284c7;"></i>
                        <span>E-Sevai Portal / Business Details</span>
                    </div>

                    <div class="grid-2">
                        <div class="field-group">
                            <label>Shop / Firm Name *</label>
                            <input type="text" name="companyName" id="companyName" value="${company?.companyName ?: ''}" placeholder="e.g. Sri Lakshmi Finance"/>
                        </div>
                        <div class="field-group">
                            <label>Money Lending License / Reg No *</label>
                            <input type="text" name="registrationNumber" id="registrationNumber" value="${company?.registrationNumber ?: ''}" placeholder="e.g. ML-2024-TN-4821"/>
                        </div>
                    </div>

                    <div class="field-group">
                        <label>Business Address *</label>
                        <input type="text" name="businessAddress" id="businessAddress" value="${company?.address ?: ''}" placeholder="Street address, locality"/>
                    </div>
                </div>

                <!-- Borrower Section -->
                <div id="borrowerSection" style="display: none;">
                    <div class="form-section-title">
                        <i class="bi bi-briefcase" style="color: #16a34a;"></i>
                        <span>Borrower Employment &amp; Income</span>
                    </div>

                    <div class="grid-2">
                        <div class="field-group">
                            <label>Occupation / Profession *</label>
                            <input type="text" name="occupation" id="occupation" value="${user?.occupation ?: ''}" placeholder="e.g. Software Engineer / Merchant"/>
                        </div>
                        <div class="field-group">
                            <label>Monthly Income (â‚¹)</label>
                            <input type="number" name="monthlyIncome" id="monthlyIncome" value="${user?.monthlyIncome ?: ''}" placeholder="e.g. 50000"/>
                        </div>
                    </div>
                </div>

                <div class="grid-2">
                    <div class="field-group">
                        <label>State</label>
                        <input type="text" name="state" id="state" value="${user?.state ?: 'Tamil Nadu'}" placeholder="e.g. Tamil Nadu"/>
                    </div>
                    <div class="field-group">
                        <label>Pincode</label>
                        <input type="text" name="pincode" id="pincode" value="${user?.pincode ?: ''}" placeholder="6-digit pincode" maxlength="6"/>
                    </div>
                </div>

                <div class="field-group">
                    <label>Residential / Permanent Address</label>
                    <input type="text" name="address" id="address" value="${user?.address ?: ''}" placeholder="Street, Door No, Area"/>
                </div>

                <div class="wizard-footer">
                    <button type="button" class="btn-wizard btn-prev" onclick="goToStep(1)">
                        <i class="bi bi-arrow-left"></i>
                        <span>Back</span>
                    </button>
                    <div>
                        <button type="button" class="btn-wizard btn-clear" onclick="clearStep2()" style="margin-right: 8px;">
                            <i class="bi bi-x-circle"></i>
                            <span>Clear</span>
                        </button>
                        <button type="button" class="btn-wizard btn-next" onclick="goToStep(3)">
                            <span>Next: Verification</span>
                            <i class="bi bi-arrow-right"></i>
                        </button>
                    </div>
                </div>
            </div>

            <!-- ================= STEP 3: Verification & Submit ================= -->
            <div class="step-content" id="stepContent3">
                <div class="form-section-title">
                    <i class="bi bi-shield-check" style="color: #0284c7;"></i>
                    <span>Identity Verification Details</span>
                </div>

                <div class="grid-2">
                    <div class="field-group">
                        <label>PAN Card Number</label>
                        <input type="text" name="panNumber" id="panNumber" value="${user?.panNumber ?: ''}" placeholder="e.g. ABCDE1234F" maxlength="10" style="text-transform: uppercase;"/>
                    </div>
                    <div class="field-group">
                        <label>Aadhaar / National ID Number</label>
                        <input type="text" name="aadhaarNumber" id="aadhaarNumber" value="${user?.aadhaarNumber ?: ''}" placeholder="12-digit Aadhaar Number" maxlength="12"/>
                    </div>
                </div>

                <!-- Review Box -->
                <div style="background: #f8fafc; border: 1.5px solid #e2e8f0; border-radius: 10px; padding: 14px 18px; margin: 16px 0;">
                    <h5 style="margin: 0 0 8px 0; color: #0f172a; font-size: 13.5px;">Review Summary:</h5>
                    <div style="font-size: 12.5px; color: #475569; display: grid; grid-template-columns: 1fr 1fr; gap: 6px;">
                        <div><strong>Account Type:</strong> <span id="summaryRole">E-Sevai Portal</span></div>
                        <div><strong>Full Name:</strong> <span id="summaryName">-</span></div>
                        <div><strong>Contact:</strong> <span>${user?.email}</span></div>
                        <div><strong>City:</strong> <span id="summaryCity">-</span></div>
                    </div>
                </div>

                <div style="display: flex; align-items: flex-start; gap: 8px; margin-bottom: 20px;">
                    <input type="checkbox" id="termsCheck" required style="margin-top: 2px; cursor: pointer;"/>
                    <label for="termsCheck" style="font-size: 12.5px; color: #475569; cursor: pointer;">
                        I declare that all information provided is accurate and adheres to the regulatory framework of the E-Sevai Portal.
                    </label>
                </div>

                <div class="wizard-footer">
                    <button type="button" class="btn-wizard btn-prev" onclick="goToStep(2)">
                        <i class="bi bi-arrow-left"></i>
                        <span>Back</span>
                    </button>
                    <button type="submit" class="btn-wizard btn-finish">
                        <i class="bi bi-check2-circle"></i>
                        <span>Complete Profile &amp; Unlock System</span>
                    </button>
                </div>
            </div>
        </g:form>
    </div>
</div>

<script>
    var currentStep = 1;

    function selectRole(role, cardElem) {
        document.getElementById('selectedUserType').value = role;
        document.querySelectorAll('.role-card').forEach(function(c) {
            c.classList.remove('selected');
        });
        cardElem.classList.add('selected');
        updateStep2Visibility(role);
    }

    function updateStep2Visibility(role) {
        var lenderSec = document.getElementById('lenderSection');
        var borrowerSec = document.getElementById('borrowerSection');
        var compInput = document.getElementById('companyName');
        var regInput = document.getElementById('registrationNumber');
        var indLabel = document.getElementById('step2IndicatorLabel');
        var btnNext1 = document.getElementById('btnNext1Label');

        if (role === 'LENDER') {
            lenderSec.style.display = 'block';
            borrowerSec.style.display = 'none';
            if (compInput) compInput.required = true;
            if (regInput) regInput.required = true;
            if (indLabel) indLabel.innerHTML = 'Business Details';
            if (btnNext1) btnNext1.innerText = 'Next: Business Details';
        } else if (role === 'BORROWER') {
            lenderSec.style.display = 'none';
            borrowerSec.style.display = 'block';
            if (compInput) compInput.required = false;
            if (regInput) regInput.required = false;
            if (indLabel) indLabel.innerHTML = 'Personal & Employment';
            if (btnNext1) btnNext1.innerText = 'Next: Profile Details';
        } else if (role === 'BOTH') {
            lenderSec.style.display = 'block';
            borrowerSec.style.display = 'block';
            if (compInput) compInput.required = true;
            if (regInput) regInput.required = true;
            if (indLabel) indLabel.innerHTML = 'Business & Details';
            if (btnNext1) btnNext1.innerText = 'Next: Business Details';
        }
    }

    function clearStep1() {
        document.getElementById('fullName').value = '';
        document.getElementById('gender').value = '';
        document.getElementById('city').value = '';
        document.getElementById('fullName').focus();
    }

    function clearStep2() {
        if (document.getElementById('companyName')) document.getElementById('companyName').value = '';
        if (document.getElementById('registrationNumber')) document.getElementById('registrationNumber').value = '';
        if (document.getElementById('businessAddress')) document.getElementById('businessAddress').value = '';
        if (document.getElementById('occupation')) document.getElementById('occupation').value = '';
        if (document.getElementById('monthlyIncome')) document.getElementById('monthlyIncome').value = '';
        if (document.getElementById('address')) document.getElementById('address').value = '';
        if (document.getElementById('pincode')) document.getElementById('pincode').value = '';
    }

    function goToStep(stepNum) {
        if (stepNum === 2) {
            var name = document.getElementById('fullName').value.trim();
            var mobile = document.getElementById('mobile').value.trim();
            var city = document.getElementById('city').value.trim();

            if (!name) {
                alert('Please enter your Full Name.');
                document.getElementById('fullName').focus();
                return;
            }
            if (!mobile || mobile.length !== 10) {
                alert('Please enter a valid 10-digit Mobile Number.');
                document.getElementById('mobile').focus();
                return;
            }
            if (!city) {
                alert('Please enter your City.');
                document.getElementById('city').focus();
                return;
            }
        }

        if (stepNum === 3) {
            var role = document.getElementById('selectedUserType').value;
            if (role === 'LENDER' || role === 'BOTH') {
                var comp = document.getElementById('companyName').value.trim();
                var reg = document.getElementById('registrationNumber').value.trim();
                if (!comp || !reg) {
                    alert('Please enter your Firm/Shop Name and License Registration Number.');
                    return;
                }
            }

            // Populate summary
            var roleText = role === 'LENDER' ? 'E-Sevai Portal' : (role === 'BORROWER' ? 'Borrower' : 'Both (Dual Role)');
            document.getElementById('summaryRole').innerText = roleText;
            document.getElementById('summaryName').innerText = document.getElementById('fullName').value.trim();
            document.getElementById('summaryCity').innerText = document.getElementById('city').value.trim();
        }

        currentStep = stepNum;

        // Update indicators
        for (var i = 1; i <= 3; i++) {
            var ind = document.getElementById('ind' + i);
            ind.classList.remove('active', 'completed');
            if (i < currentStep) {
                ind.classList.add('completed');
            } else if (i === currentStep) {
                ind.classList.add('active');
            }

            var content = document.getElementById('stepContent' + i);
            if (i === currentStep) {
                content.classList.add('active');
            } else {
                content.classList.remove('active');
            }
        }

        window.scrollTo({ top: 0, behavior: 'smooth' });
    }

    // Initialize visibility on load
    updateStep2Visibility('${(user?.userType == 'BORROWER' || session.isBorrower) ? 'BORROWER' : 'LENDER'}');
</script>

</body>
</html>

