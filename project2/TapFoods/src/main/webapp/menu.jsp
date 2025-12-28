<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
    import="java.util.*, com.tapfoods.model.Menu"%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    List<Menu> menuList = (List<Menu>) request.getAttribute("menuList");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Menu Items</title>

<style>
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
    h1 {
        background-color: rgba(180,70,100,0.68);
        border-radius: 15px;
        text-align: center;
        padding: 20px;
        font-family: 'Luckiest Guy', cursive;
        color: black;
        font-size: 48px;
        letter-spacing: 0.02em;
        margin: 20px auto;
        width: 80%;
        max-width: 800px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    }

    /* TOP NAVIGATION */
    .top-nav {
        text-align: center;
        margin: 20px 0;
    }

    .top-nav a {
        background: orange;
        color: white;
        padding: 12px 20px;
        margin: 0 10px;
        border-radius: 12px;
        text-decoration: none;
        font-size: 18px;
        font-family: 'Luckiest Guy', cursive;
        box-shadow: 0 4px #666;
        transition: 0.3s ease;
        display: inline-block;
    }

    .top-nav a:hover {
        background: #ff8000;
        transform: translateY(-3px);
    }

    /* MENU CARDS CONTAINER */
    .menu-container {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        gap: 25px;
        padding: 30px 20px;
        max-width: 1400px;
        margin: 0 auto;
    }

    /* INDIVIDUAL MENU CARD */
    .menu-card {
        width: 300px;
        background: rgba(255, 255, 255, 0.95);
        padding: 20px;
        border-radius: 20px;
        box-shadow: 0 6px 15px rgba(0,0,0,0.3);
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        border: 3px solid rgba(180,70,100,0.5);
    }

    .menu-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 10px 25px rgba(0,0,0,0.4);
    }

    .menu-card h3 {
        margin: 0 0 10px 0;
        font-size: 24px;
        color: #b44664;
        font-family: 'Luckiest Guy', cursive;
        text-align: center;
    }

    .menu-card p {
        color: #555;
        font-size: 14px;
        margin: 10px 0;
        min-height: 40px;
        text-align: center;
    }

    .price {
        font-size: 26px;
        color: #ff6600;
        font-weight: bold;
        text-align: center;
        margin: 15px 0;
        font-family: 'Luckiest Guy', cursive;
    }

    .availability {
        text-align: center;
        font-weight: bold;
        color: #28a745;
        margin: 10px 0;
    }

    /* FORM STYLING */
    .menu-card form {
        text-align: center;
        margin-top: 15px;
    }

    .menu-card input[type="number"] {
        width: 60px;
        padding: 8px;
        font-size: 16px;
        border: 2px solid #b44664;
        border-radius: 8px;
        text-align: center;
        margin: 10px 0;
    }

    .btn {
        padding: 12px 25px;
        border: none;
        background: orange;
        color: white;
        border-radius: 12px;
        cursor: pointer;
        font-size: 18px;
        font-family: 'Luckiest Guy', cursive;
        box-shadow: 0 4px #666;
        transition: 0.3s ease;
        width: 100%;
        margin-top: 10px;
    }

    .btn:hover {
        background: #ff8000;
        transform: translateY(-2px);
    }

    /* NO ITEMS MESSAGE */
    .no-items {
        background: rgba(255, 255, 255, 0.9);
        padding: 30px;
        border-radius: 15px;
        text-align: center;
        font-size: 24px;
        color: #b44664;
        font-family: 'Luckiest Guy', cursive;
        margin: 50px auto;
        max-width: 500px;
    }
</style>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&display=swap" rel="stylesheet">

</head>
<body>

<h1>🍕 Menu 🍔</h1>

<div class="top-nav">
    <a href="index.jsp">← Back</a>
    <a href="viewCart.jsp">🛒 View Cart</a>
</div>

<div class="menu-container">

<%
    if (menuList != null && !menuList.isEmpty()) {
        for (Menu menu : menuList) {
%>

    <div class="menu-card">
        <h3><%= menu.getItemName() %></h3>
        <p><%= menu.getDescription() %></p>
        
        <p class="price">₹ <%= menu.getPrice() %></p>
        
        <p class="availability">
            <%= menu.isAvailable() ? "✓ Available" : "✗ Not Available" %>
        </p>

        <form action="cart" method="post">
            <input type="hidden" name="action" value="add">
            <input type="hidden" name="itemId" value="<%= menu.getMenuId() %>">
            <input type="hidden" name="itemName" value="<%= menu.getItemName() %>">
            <input type="hidden" name="price" value="<%= menu.getPrice() %>">

            <label><strong>Quantity:</strong></label><br>
            <input type="number" name="quantity" value="1" min="1">

            <button type="submit" class="btn">Add to Cart</button>
        </form>
    </div>

<%
        }
    } else {
%>

    <div class="no-items">
        <h3>No menu items found! 🍽️</h3>
    </div>

<%
    }
%>

</div>

</body>
</html>