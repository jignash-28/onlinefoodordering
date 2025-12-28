<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.util.ArrayList, com.tapfoods.model.User, com.tapfoods.model.Restaurant" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Food Delivery</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&display=swap" rel="stylesheet">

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
    padding-top: 140px;
    padding-bottom: 40px;
}

/* HEADER */
header {
    background: rgba(180, 70, 100, 0.85);
    border-radius: 15px;
    text-align: center;
    padding: 25px 20px;
    font-family: 'Luckiest Guy', cursive;
    color: white;
    position: fixed;
    top: 20px;
    left: 50%;
    transform: translateX(-50%);
    width: 90%;
    max-width: 1200px;
    z-index: 1000;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
    text-shadow: 3px 3px 6px rgba(0, 0, 0, 0.3);
}

header h1 {
    margin: 0 0 15px 0;
    font-size: 48px;
    letter-spacing: 0.02em;
}

/* NAVIGATION BAR */
nav {
    margin-top: 10px;
    display: flex;
    justify-content: center;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
}

nav a, nav span {
    background: linear-gradient(135deg, #ff6600 0%, #ff8800 100%);
    color: white;
    padding: 10px 20px;
    border-radius: 12px;
    text-decoration: none;
    font-size: 16px;
    font-weight: bold;
    transition: all 0.3s;
    box-shadow: 0 4px 15px rgba(255, 102, 0, 0.3);
}

nav span {
    background: linear-gradient(135deg, #28a745 0%, #34d058 100%);
    cursor: default;
}

nav a:hover {
    background: linear-gradient(135deg, #ff8800 0%, #ffaa00 100%);
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(255, 102, 0, 0.4);
}

/* RESTAURANT CARD CONTAINER */
.restaurant-container {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
    gap: 30px;
    width: 90%;
    max-width: 1400px;
    margin: 30px auto;
    padding: 20px;
}

/* RESTAURANT CARD */
.restaurant-card {
    background: rgba(255, 255, 255, 0.95);
    border-radius: 20px;
    padding: 0;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease;
    overflow: hidden;
}

.restaurant-card:hover {
    transform: translateY(-8px);
    box-shadow: 0 15px 40px rgba(0, 0, 0, 0.3);
}

/* RESTAURANT IMAGE */
.restaurant-img {
    width: 100%;
    height: 220px;
    object-fit: cover;
    border-radius: 0;
}

/* CARD CONTENT */
.card-content {
    padding: 20px;
}

/* RESTAURANT TITLE */
.restaurant-card h3 {
    color: #333;
    margin: 0 0 12px 0;
    font-size: 24px;
    font-family: 'Luckiest Guy', cursive;
    letter-spacing: 0.5px;
}

/* RESTAURANT INFO */
.restaurant-card p {
    color: #666;
    margin: 8px 0;
    font-size: 16px;
    line-height: 1.6;
}

.restaurant-card p strong {
    color: #ff6600;
}

/* VIEW MENU BUTTON */
.restaurant-card a {
    display: block;
    margin-top: 15px;
    background: linear-gradient(135deg, #ff6600 0%, #ff8800 100%);
    color: white;
    padding: 12px 20px;
    text-decoration: none;
    border-radius: 12px;
    text-align: center;
    font-weight: bold;
    font-size: 18px;
    transition: all 0.3s;
    box-shadow: 0 4px 15px rgba(255, 102, 0, 0.3);
}

.restaurant-card a:hover {
    background: linear-gradient(135deg, #ff8800 0%, #ffaa00 100%);
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(255, 102, 0, 0.4);
}

/* NO DATA MESSAGE */
.no-data {
    text-align: center;
    background: rgba(255, 255, 255, 0.95);
    color: #ff6600;
    font-size: 32px;
    font-family: 'Luckiest Guy', cursive;
    padding: 60px 40px;
    margin: 50px auto;
    width: 80%;
    max-width: 600px;
    border-radius: 20px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
}

/* RESPONSIVE DESIGN */
@media (max-width: 768px) {
    body {
        padding-top: 180px;
    }
    
    header h1 {
        font-size: 32px;
    }
    
    nav {
        flex-direction: column;
        gap: 10px;
    }
    
    .restaurant-container {
        grid-template-columns: 1fr;
        width: 95%;
        gap: 20px;
    }
    
    .restaurant-card h3 {
        font-size: 20px;
    }
}

@media (max-width: 480px) {
    header h1 {
        font-size: 24px;
    }
    
    nav a, nav span {
        font-size: 14px;
        padding: 8px 15px;
    }
}
</style>

</head>
<body>

<header>
    <h1>🍕 Welcome to Online Food Delivery</h1>

    <nav>
        <a href="home">🏠 Home</a>

        <%
            User loggedInUser = (User) session.getAttribute("loggedInUser");
        %>

        <% if (loggedInUser != null) { %>

            <span>👋 Welcome, <%= loggedInUser.getUsername() %></span>
            <a href="cart">🛒 View Cart</a>
            <a href="orderHistory">📜 Order History</a>
            <a href="logout">🚪 Logout</a>

        <% } else { %>

            <a href="login.jsp">🔐 Login</a>
            <a href="signUp.jsp">📝 Register</a>

        <% } %>
    </nav>
</header>

<%
    ArrayList<Restaurant> restaurantList =
        (ArrayList<Restaurant>) session.getAttribute("restaurantList");
%>

<!-- Restaurant Listing Section -->
<div class="restaurant-container">
<%
if (restaurantList != null && !restaurantList.isEmpty()) {
    for (Restaurant restaurant : restaurantList) {
%>

        <div class="restaurant-card">

            <!-- RESTAURANT IMAGE -->
            <img class="restaurant-img"
                 src="<%= restaurant.getImagePath() %>"
                 alt="<%= restaurant.getName() %>">

            <div class="card-content">
                <h3><%= restaurant.getName() %></h3>

                <p>
                    🍽️ <strong>Cuisine:</strong> <%= restaurant.getCuisineType() %>
                </p>
                
                <p>
                    ⏱️ <strong>Delivery Time:</strong> <%= restaurant.getDeliveryTime() %> mins
                </p>

               <a href="menu?action=list&restaurantId=<%= restaurant.getRestaurantId() %>">View Menu</a>
            </div>
        </div>

<%
    }
} else {
%>
</div>

    <p class="no-data">😔 No restaurants available at the moment.</p>

<%
}
%>

</body>
</html>