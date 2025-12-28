<%@ page language="java" import="java.util.*,com.tapfoods.model.Menu" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    List<Menu> menuList = (List<Menu>) request.getAttribute("menuList");
%>

<!DOCTYPE html>
<html>
<head>
<title>Menu List</title>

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
    h2 {
        text-align: center;
        padding: 25px;
        background-color: rgba(180,70,100,0.68);
        color: white;
        margin: 20px auto;
        font-size: 42px;
        letter-spacing: 2px;
        font-family: 'Luckiest Guy', cursive;
        width: 80%;
        max-width: 800px;
        border-radius: 15px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    }

    /* TOP BAR */
    .top-bar {
        text-align: center;
        padding: 15px 20px;
        background: rgba(255, 255, 255, 0.9);
        box-shadow: 0 2px 4px rgba(0,0,0,0.2);
        border-radius: 10px;
        margin: 20px auto;
        width: 80%;
        max-width: 800px;
    }

    .top-bar a {
        background: orange;
        color: white;
        padding: 12px 20px;
        border-radius: 12px;
        text-decoration: none;
        font-weight: bold;
        font-family: 'Luckiest Guy', cursive;
        font-size: 18px;
        box-shadow: 0 4px #666;
        transition: 0.3s ease;
    }

    .top-bar a:hover {
        background: #ff8000;
        transform: translateY(-3px);
    }

    /* MENU CONTAINER */
    .menu-container {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        padding: 30px;
        gap: 25px;
    }

    /* MENU CARD */
    .menu-card {
        width: 280px;
        background: rgba(255, 255, 255, 0.95);
        padding: 25px;
        border-radius: 20px;
        box-shadow: 0 6px 15px rgba(0,0,0,0.3);
        transition: 0.3s;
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

    .menu-card h4 {
        color: #ff6600;
        margin: 15px 0;
        font-size: 26px;
        text-align: center;
        font-family: 'Luckiest Guy', cursive;
    }

    .qty-box {
        width: 60px;
        padding: 8px;
        font-size: 16px;
        border: 2px solid #b44664;
        border-radius: 8px;
        text-align: center;
    }

    .add-btn {
        width: 100%;
        padding: 12px;
        background-color: orange;
        border: none;
        border-radius: 12px;
        color: white;
        font-weight: bold;
        font-size: 18px;
        cursor: pointer;
        transition: 0.3s;
        font-family: 'Luckiest Guy', cursive;
        box-shadow: 0 4px #666;
        margin-top: 10px;
    }

    .add-btn:hover {
        background-color: #ff8000;
        transform: translateY(-2px);
    }

    label {
        font-weight: bold;
        color: #333;
    }
</style>

<link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&display=swap" rel="stylesheet">

</head>
<body>

<h2>🍽️ Menu 🍽️</h2>

<div class="top-bar">
    <a href="viewCart.jsp">🛒 View Cart</a>
</div>

<div class="menu-container">

<%
if (menuList != null && !menuList.isEmpty()) {
    for (Menu m : menuList) {
%>

<div class="menu-card">
    <h3><%= m.getItemName() %></h3>
    <p><%= m.getDescription() %></p>
    <h4>₹ <%= m.getPrice() %></h4>

    <form action="cart" method="post">
        <input type="hidden" name="action" value="add">
        <input type="hidden" name="itemId" value="<%= m.getMenuId() %>">
        <input type="hidden" name="itemName" value="<%= m.getItemName() %>">
        <input type="hidden" name="price" value="<%= m.getPrice() %>">

        <label>Qty:</label>
        <input type="number" name="quantity" value="1" min="1" class="qty-box">
        <br>

        <button type="submit" class="add-btn">Add to Cart</button>
    </form>
</div>

<%
    }
}
%>

</div>

</body>
</html>