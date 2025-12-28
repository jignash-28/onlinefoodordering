<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign Up - Food Delivery</title>

<style>
/* GLOBAL PAGE STYLING */
body {
    background: url('https://cdn2.vectorstock.com/i/1000x1000/49/06/cute-food-background-kawaii-cartoons-vector-20294906.jpg');
    background-size: cover;
    background-repeat: repeat;
    background-attachment: fixed;
    background-position: center;
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
}

/* SIGNUP FORM CONTAINER */
.signup-container {
    background: rgba(255, 255, 255, 0.95);
    border-radius: 20px;
    padding: 40px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
    width: 450px;
    margin: 20px;
}

.signup-container h1 {
    font-family: 'Luckiest Guy', cursive;
    color: #ff6600;
    text-align: center;
    font-size: 42px;
    margin-bottom: 10px;
    text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
}

.signup-container p {
    text-align: center;
    color: #666;
    margin-bottom: 30px;
    font-size: 16px;
}

/* FORM STYLING */
.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    color: #333;
    font-weight: bold;
    margin-bottom: 8px;
    font-size: 15px;
}

.form-group input,
.form-group textarea {
    width: 100%;
    padding: 12px 15px;
    border: 2px solid #ddd;
    border-radius: 10px;
    font-size: 15px;
    transition: border-color 0.3s;
    box-sizing: border-box;
}

.form-group input:focus,
.form-group textarea:focus {
    outline: none;
    border-color: #ff6600;
    box-shadow: 0 0 8px rgba(255, 102, 0, 0.2);
}

.form-group textarea {
    resize: vertical;
    min-height: 80px;
    font-family: Arial, sans-serif;
}

/* SUBMIT BUTTON */
.submit-btn {
    width: 100%;
    background: linear-gradient(135deg, #ff6600 0%, #ff8800 100%);
    color: white;
    padding: 15px;
    border: none;
    border-radius: 10px;
    font-size: 18px;
    font-weight: bold;
    cursor: pointer;
    margin-top: 10px;
    transition: all 0.3s;
    box-shadow: 0 4px 15px rgba(255, 102, 0, 0.3);
}

.submit-btn:hover {
    background: linear-gradient(135deg, #ff8800 0%, #ffaa00 100%);
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(255, 102, 0, 0.4);
}

/* LOGIN LINK */
.login-link {
    text-align: center;
    margin-top: 20px;
    color: #666;
}

.login-link a {
    color: #ff6600;
    text-decoration: none;
    font-weight: bold;
    transition: color 0.3s;
}

.login-link a:hover {
    color: #ff8800;
    text-decoration: underline;
}

/* ERROR MESSAGE */
.error-message {
    background: #ffebee;
    color: #d32f2f;
    padding: 12px;
    border-radius: 8px;
    margin-bottom: 20px;
    border-left: 4px solid #d32f2f;
    display: none;
}

.error-message.show {
    display: block;
}

/* SUCCESS MESSAGE */
.success-message {
    background: #e8f5e9;
    color: #2e7d32;
    padding: 12px;
    border-radius: 8px;
    margin-bottom: 20px;
    border-left: 4px solid #2e7d32;
    display: none;
}

.success-message.show {
    display: block;
}

/* BACK BUTTON */
.back-btn {
    position: fixed;
    top: 20px;
    left: 20px;
    background: rgba(255, 102, 0, 0.9);
    color: white;
    padding: 10px 20px;
    border-radius: 10px;
    text-decoration: none;
    font-weight: bold;
    transition: all 0.3s;
    box-shadow: 0 3px 10px rgba(0,0,0,0.2);
}

.back-btn:hover {
    background: rgba(255, 136, 0, 0.9);
    transform: translateY(-2px);
}

/* MOBILE RESPONSIVE */
@media (max-width: 600px) {
    .signup-container {
        width: 90%;
        padding: 30px 20px;
    }
    
    .signup-container h1 {
        font-size: 32px;
    }
}
</style>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&display=swap" rel="stylesheet">

</head>
<body>

<a href="index.jsp" class="back-btn">← Back to Home</a>

<div class="signup-container">
    <h1>🍕 Sign Up</h1>
    <p>Create your account to start ordering!</p>
    
    <!-- Error Message (shown if registration fails) -->
    <% String error = (String) request.getAttribute("errorMessage"); %>
    <% if(error != null) { %>
        <div class="error-message show">
            ⚠️ <%= error %>
        </div>
    <% } %>
    
    <!-- Success Message -->
    <% String success = (String) request.getAttribute("successMessage"); %>
    <% if(success != null) { %>
        <div class="success-message show">
            ✓ <%= success %>
        </div>
    <% } %>
    
    <form action="signUp" method="post" onsubmit="return validateForm()">
        
        <div class="form-group">
            <label for="username">👤 Full Name</label>
            <input type="text" id="username" name="username" 
                   placeholder="Enter your full name" required>
        </div>
        
        <div class="form-group">
            <label for="email">📧 Email Address</label>
            <input type="email" id="email" name="email" 
                   placeholder="your.email@example.com" required>
        </div>
        
        <div class="form-group">
            <label for="phonenumber">📱 Phone Number</label>
            <input type="tel" id="phonenumber" name="phonenumber" 
                   placeholder="Enter 10-digit phone number" 
                   pattern="[0-9]{10}" required>
        </div>
        
        <div class="form-group">
            <label for="password">🔒 Password</label>
            <input type="password" id="password" name="password" 
                   placeholder="Create a strong password" 
                   minlength="6" required>
        </div>
        
        <div class="form-group">
            <label for="confirmPassword">🔒 Confirm Password</label>
            <input type="password" id="confirmPassword" name="confirmPassword" 
                   placeholder="Re-enter your password" 
                   minlength="6" required>
        </div>
        
        <div class="form-group">
            <label for="address">🏠 Delivery Address</label>
            <textarea id="address" name="address" 
                      placeholder="Enter your complete address for delivery" required></textarea>
        </div>
        
        <button type="submit" class="submit-btn">Create Account</button>
    </form>
    
    <div class="login-link">
        Already have an account? <a href="login.jsp">Login here</a>
    </div>
</div>

<script>
function validateForm() {
    var password = document.getElementById("password").value;
    var confirmPassword = document.getElementById("confirmPassword").value;
    var phone = document.getElementById("phonenumber").value;
    
    // Check if passwords match
    if (password !== confirmPassword) {
        alert("Passwords do not match!");
        return false;
    }
    
    // Validate phone number
    if (phone.length !== 10 || isNaN(phone)) {
        alert("Please enter a valid 10-digit phone number!");
        return false;
    }
    
    // Check password strength
    if (password.length < 6) {
        alert("Password must be at least 6 characters long!");
        return false;
    }
    
    return true;
}
</script>

</body>
</html>