<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Food Delivery</title>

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
}

/* HEADER */
header {
    background-color: rgba(180,70,100,0.68);
    border-radius: 15px;
    text-align: center;
    padding: 20px 0;
    font-family: 'Luckiest Guy', cursive;
    color: black;
    font-size: 66px;
    letter-spacing: 0.02em;
    position: fixed;
    top: 13px;
    left: 1%;
    width: 50%;
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
}

/* BUTTON AREA */
.button-container {
    margin-top: 200px; /* spacing below header */
    text-align: center;
}

/* SIGNUP / LOGIN BUTTONS */
.button-container a {
    background: orange;
    color: white;
    padding: 15px 25px;
    margin: 0 20px;
    border-radius: 15px;
    text-decoration: none;
    font-size: 25px;
    font-family: 'Luckiest Guy', cursive;
    box-shadow: 0 5px #666;
    transition: 0.3s ease;
}

.button-container a:hover {
    background: #ff8000;
    transform: translateY(-3px);
}
</style>

<!-- Google Font for header -->
<link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&display=swap" rel="stylesheet">

</head>
<body>

<header>
<center>Welcome!</center>
  
</header>

<div class="button-container">
    <a href="signUp.jsp">Sign Up</a>
    <a href="login.jsp">Login</a>
</div>

</body>
</html>
