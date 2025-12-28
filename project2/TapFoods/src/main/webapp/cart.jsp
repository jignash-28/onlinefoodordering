<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.tapfoods.model.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Cart</title>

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
    padding-bottom: 40px;
}

/* HEADER */
header {
    background: rgba(180,70,100,0.85);
    border-radius: 15px;
    text-align: center;
    padding: 25px 0;
    font-family: 'Luckiest Guy', cursive;
    color: white;
    font-size: 50px;
    letter-spacing: 0.02em;
    width: 60%;
    margin: 20px auto;
    box-shadow: 0 8px 20px rgba(0,0,0,0.3);
    text-shadow: 3px 3px 6px rgba(0,0,0,0.3);
}

/* TOP BAR */
.top-bar {
    text-align: center;
    padding: 15px;
    background: rgba(255, 255, 255, 0.9);
    box-shadow: 0 3px 10px rgba(0,0,0,0.2);
    margin-bottom: 20px;
}

.top-bar a {
    background: linear-gradient(135deg, #ff6600 0%, #ff8800 100%);
    color: white;
    padding: 12px 25px;
    border-radius: 12px;
    text-decoration: none;
    font-weight: bold;
    font-size: 16px;
    transition: all 0.3s;
    box-shadow: 0 4px 15px rgba(255, 102, 0, 0.3);
}

.top-bar a:hover {
    background: linear-gradient(135deg, #ff8800 0%, #ffaa00 100%);
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(255, 102, 0, 0.4);
}

/* CART CONTAINER */
.cart-container {
    width: 85%;
    margin: 30px auto;
    background: rgba(255, 255, 255, 0.95);
    border-radius: 20px;
    padding: 35px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.3);
}

/* TABLE */
table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
    background: white;
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 3px 10px rgba(0,0,0,0.1);
}

th {
    background: linear-gradient(135deg, #ff6600 0%, #ff8800 100%);
    color: white;
    font-size: 20px;
    padding: 15px;
    font-weight: bold;
}

td {
    text-align: center;
    padding: 15px;
    font-size: 17px;
    border-bottom: 1px solid #eee;
}

tr:hover td {
    background: #fff8f0;
}

tr:last-child td {
    border-bottom: none;
}

/* INPUTS */
input[type="number"] {
    width: 70px;
    padding: 8px;
    border-radius: 8px;
    border: 2px solid #ddd;
    text-align: center;
    font-size: 16px;
}

input[type="number"]:focus {
    outline: none;
    border-color: #ff6600;
}

/* BUTTONS */
input[type="submit"], .checkout-btn {
    background: linear-gradient(135deg, #ff6600 0%, #ff8800 100%);
    color: white;
    padding: 10px 20px;
    border-radius: 12px;
    border: none;
    cursor: pointer;
    font-size: 16px;
    font-weight: bold;
    box-shadow: 0 4px 15px rgba(255, 102, 0, 0.3);
    transition: 0.3s ease;
}

input[type="submit"]:hover, .checkout-btn:hover {
    background: linear-gradient(135deg, #ff8800 0%, #ffaa00 100%);
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(255, 102, 0, 0.4);
}

.remove-btn {
    background: linear-gradient(135deg, #dc3545 0%, #e74c3c 100%);
}

.remove-btn:hover {
    background: linear-gradient(135deg, #c82333 0%, #dc3545 100%);
}

/* TOTAL */
.total {
    text-align: right;
    font-size: 32px;
    margin-top: 25px;
    font-family: 'Luckiest Guy', cursive;
    color: #ff6600;
    padding: 20px;
    background: linear-gradient(135deg, #fff8f0 0%, #ffe8cc 100%);
    border-radius: 12px;
    border: 3px solid #ff6600;
}

/* CHECKOUT SECTION */
.checkout-section {
    text-align: center;
    margin-top: 30px;
}

.checkout-btn {
    font-size: 20px;
    padding: 15px 40px;
    font-family: 'Luckiest Guy', cursive;
    background: linear-gradient(135deg, #28a745 0%, #34d058 100%);
    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);
    text-decoration: none;
    display: inline-block;
}

.checkout-btn:hover {
    background: linear-gradient(135deg, #218838 0%, #28a745 100%);
    box-shadow: 0 6px 20px rgba(40, 167, 69, 0.4);
}

/* EMPTY CART */
.empty-cart {
    text-align: center;
    font-size: 36px;
    font-family: 'Luckiest Guy', cursive;
    color: #ff6600;
    padding: 60px 20px;
}

/* MOBILE RESPONSIVE */
@media (max-width: 768px) {
    header {
        width: 90%;
        font-size: 36px;
    }
    
    .cart-container {
        width: 95%;
        padding: 20px;
    }
    
    table {
        font-size: 14px;
    }
    
    th, td {
        padding: 10px 5px;
    }
    
    .total {
        font-size: 24px;
    }
}
</style>

</head>
<body>

<div class="top-bar">
    <a href="home">← Back to Home</a>
</div>

<header>🛒 Your Cart</header>

<div class="cart-container">

<%
    Cart cart = (Cart) session.getAttribute("cart");
    double grandTotal = 0;
%>

<% if (cart != null && !cart.getItems().isEmpty()) { %>

<table>
<tr>
    <th>Item</th>
    <th>Price</th>
    <th>Quantity</th>
    <th>Total</th>
    <th>Action</th>
</tr>

<% for (CartItem item : cart.getItems().values()) {
    grandTotal += item.getTotalPrice();
%>
<tr>
    <td><strong><%= item.getItemName() %></strong></td>
    <td>₹ <%= String.format("%.2f", item.getPrice()) %></td>

    <td>
        <form action="cart" method="post" style="display: inline;">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
            <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1">
            <input type="submit" value="Update">
        </form>
    </td>

    <td><strong>₹ <%= String.format("%.2f", item.getTotalPrice()) %></strong></td>

    <td>
        <form action="cart" method="post" style="display: inline;">
            <input type="hidden" name="action" value="remove">
            <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
            <input type="submit" value="Remove" class="remove-btn">
        </form>
    </td>
</tr>
<% } %>
</table>

<div class="total">
    💰 Grand Total: ₹ <%= String.format("%.2f", grandTotal) %>
</div>

<div class="checkout-section">
    <a href="checkout.jsp" class="checkout-btn">✅ Proceed to Checkout</a>
</div>

<% } else { %>
    <div class="empty-cart">😔 Your cart is empty!</div>
    <div style="text-align: center; margin-top: 20px;">
        <a href="home" class="checkout-btn">🍽️ Browse Restaurants</a>
    </div>
<% } %> 

</div>

</body>
</html>