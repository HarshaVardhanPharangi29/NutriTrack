<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NutriTrack | Create Account</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
            background: linear-gradient(135deg, #2ecc71 0%, #27ae60 50%, #16a085 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0;
            padding: 20px;
        }

        @keyframes gradientShift {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .floating-shapes {
            position: absolute;
            width: 100%;
            height: 100%;
            overflow: hidden;
            z-index: 0;
        }

        .shape {
            position: absolute;
            opacity: 0.1;
            animation: float 20s infinite ease-in-out;
        }

        .shape:nth-child(1) {
            width: 80px;
            height: 80px;
            background: white;
            border-radius: 50%;
            top: 20%;
            left: 10%;
            animation-delay: 0s;
        }

        .shape:nth-child(2) {
            width: 120px;
            height: 120px;
            background: white;
            border-radius: 30% 70% 70% 30% / 30% 30% 70% 70%;
            top: 60%;
            right: 10%;
            animation-delay: 2s;
        }

        .shape:nth-child(3) {
            width: 100px;
            height: 100px;
            background: white;
            border-radius: 63% 37% 54% 46% / 55% 48% 52% 45%;
            bottom: 20%;
            left: 30%;
            animation-delay: 4s;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0) rotate(0deg); }
            33% { transform: translateY(-20px) rotate(120deg); }
            66% { transform: translateY(20px) rotate(240deg); }
        }

        .register-container {
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            box-shadow: 0 30px 60px rgba(0, 0, 0, 0.15), 0 10px 20px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 520px;
            padding: 48px;
            text-align: center;
            border: 1px solid rgba(255, 255, 255, 0.3);
            position: relative;
            z-index: 10;
            animation: slideUp 0.8s ease-out;
            max-height: 90vh;
            overflow-y: auto;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .logo {
            width: 90px;
            height: 90px;
            background: linear-gradient(135deg, #27ae60, #2ecc71);
            border-radius: 50%;
            margin: 0 auto 24px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 42px;
            color: white;
            font-weight: bold;
            position: relative;
            animation: pulse 2s infinite;
            box-shadow: 0 10px 25px rgba(39, 174, 96, 0.3);
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
        }

        h1 {
            color: #1a202c;
            margin-bottom: 8px;
            font-size: 32px;
            font-weight: 800;
            background: linear-gradient(135deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .subtitle {
            color: #64748b;
            margin-bottom: 36px;
            font-size: 16px;
            font-weight: 400;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 24px;
        }

        .form-group {
            margin-bottom: 24px;
            text-align: left;
            position: relative;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #374151;
            font-weight: 600;
            font-size: 14px;
        }

        .input-wrapper {
            position: relative;
        }

        .input-icon {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #9ca3af;
            font-size: 18px;
            transition: color 0.3s ease;
        }

        input, select {
            width: 100%;
            padding: 16px 16px 16px 48px;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: #f9fafb;
            font-weight: 500;
        }

        input:focus, select:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        input:focus + .input-icon,
        select:focus + .input-icon {
            color: #667eea;
        }

        .validation-message {
            position: absolute;
            bottom: -20px;
            left: 0;
            font-size: 12px;
            color: #dc2626;
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .validation-message.show {
            opacity: 1;
        }

        .strength-meter {
            height: 4px;
            background: #e5e7eb;
            border-radius: 2px;
            margin-top: 8px;
            overflow: hidden;
        }

        .strength-meter-fill {
            height: 100%;
            border-radius: 2px;
            transition: all 0.3s ease;
            width: 0%;
        }

        .strength-weak { background: #dc2626; width: 33%; }
        .strength-medium { background: #f59e0b; width: 66%; }
        .strength-strong { background: #10b981; width: 100%; }

        .btn-register {
            width: 100%;
            padding: 16px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 16px;
            position: relative;
            overflow: hidden;
        }

        .btn-register::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: left 0.5s ease;
        }

        .btn-register:hover::before {
            left: 100%;
        }

        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 35px rgba(102, 126, 234, 0.4);
        }

        .btn-register:active {
            transform: translateY(0);
        }

        .error-message {
            background: linear-gradient(135deg, #fee2e2, #fecaca);
            color: #dc2626;
            padding: 16px;
            border-radius: 12px;
            margin-bottom: 24px;
            border: 1px solid #fca5a5;
            font-size: 14px;
            font-weight: 600;
            animation: shake 0.5s ease-in-out;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }

        .success-message {
            background: linear-gradient(135deg, #dcfce7, #bbf7d0);
            color: #16a34a;
            padding: 16px;
            border-radius: 12px;
            margin-bottom: 24px;
            border: 1px solid #86efac;
            font-size: 14px;
            font-weight: 600;
            animation: slideDown 0.5s ease-out;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .links {
            margin-top: 32px;
            font-size: 15px;
            color: #64748b;
        }

        .links a {
            color: #667eea;
            text-decoration: none;
            font-weight: 700;
            transition: all 0.3s ease;
            position: relative;
        }

        .links a::after {
            content: '';
            position: absolute;
            bottom: -2px;
            left: 0;
            width: 0;
            height: 2px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            transition: width 0.3s ease;
        }

        .links a:hover::after {
            width: 100%;
        }

        .section-title {
            text-align: left;
            margin: 32px 0 20px 0;
            padding-bottom: 12px;
            border-bottom: 2px solid #e5e7eb;
            color: #1f2937;
            font-weight: 700;
            font-size: 16px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .section-title:first-of-type {
            margin-top: 0;
        }

        .password-toggle {
            position: absolute;
            right: 16px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #9ca3af;
            font-size: 18px;
            transition: color 0.3s ease;
        }

        .password-toggle:hover {
            color: #667eea;
        }

        .password-strength-text {
            font-size: 12px;
            margin-top: 4px;
            font-weight: 500;
        }

        .strength-weak-text { color: #dc2626; }
        .strength-medium-text { color: #f59e0b; }
        .strength-strong-text { color: #10b981; }

        @media (max-width: 600px) {
            .register-container {
                padding: 30px 20px;
            }
            
            .form-row {
                grid-template-columns: 1fr;
                gap: 0;
            }
            
            h1 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>

<div class="floating-shapes">
    <div class="shape"></div>
    <div class="shape"></div>
    <div class="shape"></div>
</div>

<div class="register-container">
    <div class="logo">🥗</div>
    <h1>Create Account</h1>
    <p class="subtitle">Start your nutrition journey today</p>
    
    <% 
        String msg = request.getParameter("msg");
        if (msg != null) {
            if (msg.equals("success")) {
                out.println("<div class='success-message'>✅ Registration successful! Please login.</div>");
            } else if (msg.equals("failed")) {
                out.println("<div class='error-message'>❌ Registration failed. Please try again.</div>");
            } else if (msg.equals("error")) {
                out.println("<div class='error-message'>⚠️ An error occurred. Please try again.</div>");
            }
        }
    %>
    
    <form action="RegisterServlet" method="POST">
        <div class="section-title">👤 Account Information</div>
        
        <div class="form-group">
            <label for="username">Username *</label>
            <div class="input-wrapper">
                <input type="text" id="username" name="username" placeholder="Choose a username" required>
                <i class="fas fa-user input-icon"></i>
            </div>
            <div class="validation-message" id="username-error"></div>
        </div>
        
        <div class="form-group">
            <label for="email">Email *</label>
            <div class="input-wrapper">
                <input type="email" id="email" name="email" placeholder="your@email.com" required>
                <i class="fas fa-envelope input-icon"></i>
            </div>
            <div class="validation-message" id="email-error"></div>
        </div>
        
        <div class="form-group">
            <label for="password">Password *</label>
            <div class="input-wrapper">
                <input type="password" id="password" name="password" placeholder="Create a strong password" required>
                <i class="fas fa-lock input-icon"></i>
                <i class="fas fa-eye password-toggle" id="password-toggle"></i>
            </div>
            <div class="strength-meter">
                <div class="strength-meter-fill" id="strength-meter"></div>
            </div>
            <div class="password-strength-text" id="strength-text"></div>
            <div class="validation-message" id="password-error"></div>
        </div>

        <div class="section-title">📊 Personal Information</div>
        
        <div class="form-row">
            <div class="form-group">
                <label for="age">Age *</label>
                <div class="input-wrapper">
                    <input type="number" id="age" name="age" placeholder="25" min="1" max="120" required>
                    <i class="fas fa-calendar input-icon"></i>
                </div>
                <div class="validation-message" id="age-error"></div>
            </div>
            
            <div class="form-group">
                <label for="gender">Gender *</label>
                <div class="input-wrapper">
                    <select id="gender" name="gender" required>
                        <option value="">Select</option>
                        <option value="male">Male</option>
                        <option value="female">Female</option>
                        <option value="other">Other</option>
                    </select>
                    <i class="fas fa-venus-mars input-icon"></i>
                </div>
                <div class="validation-message" id="gender-error"></div>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label for="weight">Weight (kg) *</label>
                <div class="input-wrapper">
                    <input type="number" id="weight" name="weight" placeholder="70.5" step="0.1" min="20" max="300" required>
                    <i class="fas fa-weight input-icon"></i>
                </div>
                <div class="validation-message" id="weight-error"></div>
            </div>
            
            <div class="form-group">
                <label for="height">Height (cm) *</label>
                <div class="input-wrapper">
                    <input type="number" id="height" name="height" placeholder="175" min="50" max="250" required>
                    <i class="fas fa-ruler-vertical input-icon"></i>
                </div>
                <div class="validation-message" id="height-error"></div>
            </div>
        </div>

        <div class="section-title">🎯 Nutrition Goals</div>
        
        <div class="form-group">
            <label for="goal">Daily Calorie Goal *</label>
            <div class="input-wrapper">
                <input type="number" id="goal" name="goal" placeholder="2000" min="500" max="5000" required>
                <i class="fas fa-bullseye input-icon"></i>
            </div>
            <small style="color: #64748b; font-size: 12px; display: block; margin-top: 5px;">
                Recommended: 2000 kcal for adults
            </small>
            <div class="validation-message" id="goal-error"></div>
        </div>
        
        <button type="submit" class="btn-register">Create Account</button>
    </form>

    <div class="links">
        Already have an account? <a href="index.jsp">Sign in here</a>
    </div>
</div>

<script>
// Password strength checker
function checkPasswordStrength(password) {
    let strength = 0;
    const strengthMeter = document.getElementById('strength-meter');
    const strengthText = document.getElementById('strength-text');
    
    if (password.length >= 8) strength++;
    if (password.match(/[a-z]/) && password.match(/[A-Z]/)) strength++;
    if (password.match(/[0-9]/)) strength++;
    if (password.match(/[^a-zA-Z0-9]/)) strength++;
    
    strengthMeter.className = 'strength-meter-fill';
    
    if (strength <= 1) {
        strengthMeter.classList.add('strength-weak');
        strengthText.textContent = 'Weak password';
        strengthText.className = 'password-strength-text strength-weak-text';
    } else if (strength === 2) {
        strengthMeter.classList.add('strength-medium');
        strengthText.textContent = 'Medium strength';
        strengthText.className = 'password-strength-text strength-medium-text';
    } else {
        strengthMeter.classList.add('strength-strong');
        strengthText.textContent = 'Strong password';
        strengthText.className = 'password-strength-text strength-strong-text';
    }
}

// Password toggle
document.getElementById('password-toggle').addEventListener('click', function() {
    const passwordInput = document.getElementById('password');
    const icon = this;
    
    if (passwordInput.type === 'password') {
        passwordInput.type = 'text';
        icon.classList.remove('fa-eye');
        icon.classList.add('fa-eye-slash');
    } else {
        passwordInput.type = 'password';
        icon.classList.remove('fa-eye-slash');
        icon.classList.add('fa-eye');
    }
});

// Real-time password strength check
document.getElementById('password').addEventListener('input', function() {
    checkPasswordStrength(this.value);
});

// Form validation
function validateField(fieldId, validationFn, errorMsg) {
    const field = document.getElementById(fieldId);
    const errorElement = document.getElementById(fieldId + '-error');
    
    field.addEventListener('blur', function() {
        if (!validationFn(this.value)) {
            errorElement.textContent = errorMsg;
            errorElement.classList.add('show');
            field.style.borderColor = '#dc2626';
        } else {
            errorElement.classList.remove('show');
            field.style.borderColor = '#e5e7eb';
        }
    });
}

// Validation functions
validateField('username', (value) => value.length >= 3 && value.length <= 20, 'Username must be 3-20 characters');
validateField('email', (value) => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value), 'Please enter a valid email');
validateField('password', (value) => value.length >= 8, 'Password must be at least 8 characters');
validateField('age', (value) => value >= 1 && value <= 120, 'Age must be between 1 and 120');
validateField('weight', (value) => value >= 20 && value <= 300, 'Weight must be between 20 and 300 kg');
validateField('height', (value) => value >= 50 && value <= 250, 'Height must be between 50 and 250 cm');
validateField('goal', (value) => value >= 500 && value <= 5000, 'Goal must be between 500 and 5000 kcal');

// Gender validation
document.getElementById('gender').addEventListener('change', function() {
    const errorElement = document.getElementById('gender-error');
    if (!this.value) {
        errorElement.textContent = 'Please select a gender';
        errorElement.classList.add('show');
        this.style.borderColor = '#dc2626';
    } else {
        errorElement.classList.remove('show');
        this.style.borderColor = '#e5e7eb';
    }
});
</script>

</body>
</html>