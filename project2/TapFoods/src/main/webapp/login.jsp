<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - Food Delivery</title>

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

/* LOGIN FORM CONTAINER */
.login-container {
    background: rgba(255, 255, 255, 0.95);
    border-radius: 20px;
    padding: 40px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
    width: 400px;
    margin: 20px;
}

.login-container h1 {
    font-family: 'Luckiest Guy', cursive;
    color: #ff6600;
    text-align: center;
    font-size: 42px;
    margin-bottom: 10px;
    text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
}

.login-container p {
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

.form-group input {
    width: 100%;
    padding: 12px 15px;
    border: 2px solid #ddd;
    border-radius: 10px;
    font-size: 15px;
    transition: border-color 0.3s;
    box-sizing: border-box;
}

.form-group input:focus {
    outline: none;
    border-color: #ff6600;
    box-shadow: 0 0 8px rgba(255, 102, 0, 0.2);
}

/* REMEMBER ME CHECKBOX */
.remember-me {
    display: flex;
    align-items: center;
    margin-bottom: 20px;
}

.remember-me input[type="checkbox"] {
    width: auto;
    margin-right: 8px;
    cursor: pointer;
    transform: scale(1.2);
}

.remember-me label {
    cursor: pointer;
    color: #555;
    font-size: 14px;
}

/* LOGIN BUTTON */
.login-btn {
    width: 100%;
    background: linear-gradient(135deg, #ff6600 0%, #ff8800 100%);
    color: white;
    padding: 15px;
    border: none;
    border-radius: 10px;
    font-size: 18px;
    font-weight: bold;
    cursor: pointer;
    transition: all 0.3s;
    box-shadow: 0 4px 15px rgba(255, 102, 0, 0.3);
}

.login-btn:hover {
    background: linear-gradient(135deg, #ff8800 0%, #ffaa00 100%);
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(255, 102, 0, 0.4);
}

/* SIGNUP LINK */
.signup-link {
    text-align: center;
    margin-top: 20px;
    color: #666;
}

.signup-link a {
    color: #ff6600;
    text-decoration: none;
    font-weight: bold;
    transition: color 0.3s;
}

.signup-link a:hover {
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

/* DATALIST STYLING */
datalist {
    display: none;
}

/* MOBILE RESPONSIVE */
@media (max-width: 600px) {
    .login-container {
        width: 90%;
        padding: 30px 20px;
    }
    
    .login-container h1 {
        font-size: 32px;
    }
}
</style>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&display=swap" rel="stylesheet">

</head>
<body>

<a href="index.jsp" class="back-btn">← Back to Home</a>

<div class="login-container">
    <h1>🍔 Login</h1>
    <p>Welcome back! Please login to continue</p>
    
    <!-- Error Message -->
    <% String error = (String) request.getAttribute("errorMessage"); %>
    <% if(error != null) { %>
        <div class="error-message show">
            ⚠️ <%= error %>
        </div>
    <% } %>
    
    <form action="login" method="post" id="loginForm" autocomplete="on">
        
        <div class="form-group">
            <label for="email">📧 Email Address</label>
            <input type="email" 
                   name="email" 
                   id="email"
                   autocomplete="email" 
                   placeholder="your.email@example.com"
                   required
                   list="emailList">
            <datalist id="emailList"></datalist>
        </div>
        
        <div class="form-group">
            <label for="password">🔒 Password</label>
            <input type="password" 
                   name="password" 
                   id="password"
                   autocomplete="current-password"
                   placeholder="Enter your password"
                   required>
        </div>

        <div class="remember-me">
            <input type="checkbox" id="rememberMe" name="rememberMe" checked>
            <label for="rememberMe">Remember Me</label>
        </div>

        <button type="submit" class="login-btn">Login</button>
    </form>

    <div class="signup-link">
        Don't have an account? <a href="signUp.jsp">Sign up here</a>
    </div>
</div>

<script>
    // Load saved emails on page load
    window.addEventListener('DOMContentLoaded', function() {
        loadSavedEmails();
        loadRememberedCredentials();
    });

    // Load saved email addresses from memory
    function loadSavedEmails() {
        const savedEmails = getSavedEmails();
        const datalist = document.getElementById('emailList');
        
        savedEmails.forEach(email => {
            const option = document.createElement('option');
            option.value = email;
            datalist.appendChild(option);
        });
    }

    // Load remembered credentials if "Remember Me" was checked
    function loadRememberedCredentials() {
        const rememberedEmail = getRememberedEmail();
        const rememberedPassword = getRememberedPassword();
        const rememberMe = getRememberMe();
        
        if (rememberMe && rememberedEmail) {
            document.getElementById('email').value = rememberedEmail;
            if (rememberedPassword) {
                document.getElementById('password').value = rememberedPassword;
            }
            document.getElementById('rememberMe').checked = true;
        }
    }

    // Save credentials when form is submitted
    document.getElementById('loginForm').addEventListener('submit', function(e) {
        const email = document.getElementById('email').value;
        const password = document.getElementById('password').value;
        const rememberMe = document.getElementById('rememberMe').checked;
        
        // Save email to the list
        let savedEmails = getSavedEmails();
        if (!savedEmails.includes(email)) {
            savedEmails.push(email);
            if (savedEmails.length > 5) {
                savedEmails.shift();
            }
            setSavedEmails(savedEmails);
        }
        
        // Save or remove credentials based on "Remember Me"
        if (rememberMe) {
            setRememberedEmail(email);
            setRememberedPassword(password);
            setRememberMe(true);
        } else {
            clearRememberedCredentials();
            setRememberMe(false);
        }
    });

    // Auto-fill password when email is selected
    document.getElementById('email').addEventListener('input', function() {
        const email = this.value;
        const rememberedEmail = getRememberedEmail();
        const rememberedPassword = getRememberedPassword();
        
        if (email === rememberedEmail && rememberedPassword) {
            document.getElementById('password').value = rememberedPassword;
        }
    });

    // Memory-based storage functions
    let memoryStore = {
        savedEmails: [],
        rememberedEmail: '',
        rememberedPassword: '',
        rememberMe: false
    };

    function getSavedEmails() { return memoryStore.savedEmails || []; }
    function setSavedEmails(emails) { memoryStore.savedEmails = emails; }
    function getRememberedEmail() { return memoryStore.rememberedEmail || ''; }
    function setRememberedEmail(email) { memoryStore.rememberedEmail = email; }
    function getRememberedPassword() { return memoryStore.rememberedPassword || ''; }
    function setRememberedPassword(pwd) { memoryStore.rememberedPassword = pwd; }
    function getRememberMe() { return memoryStore.rememberMe || false; }
    function setRememberMe(val) { memoryStore.rememberMe = val; }
    function clearRememberedCredentials() {
        memoryStore.rememberedEmail = '';
        memoryStore.rememberedPassword = '';
    }
</script>

</body>
</html>