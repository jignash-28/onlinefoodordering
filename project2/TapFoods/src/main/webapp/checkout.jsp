<%@ page import="java.util.*, com.tapfoods.model.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Checkout</title>

<link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&display=swap" rel="stylesheet">

<style>
body {
    background: url('https://cdn2.vectorstock.com/i/1000x1000/49/06/cute-food-background-kawaii-cartoons-vector-20294906.jpg');
    background-size: cover;
    font-family: Arial, sans-serif;
    margin: 0; padding: 0;
}
header {
    background-color: rgba(180,70,100,0.68);
    border-radius: 15px;
    text-align: center;
    padding: 20px 0;
    font-family: 'Luckiest Guy', cursive;
    color: black;
    font-size: 50px;
    width: 60%;
    margin: 20px auto;
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
}
.checkout-container {
    width: 70%;
    margin: 30px auto;
    background: rgba(255, 255, 255, 0.92);
    border-radius: 20px;
    padding: 30px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.3);
}
ul { list-style: none; padding: 0; }
li {
    background: #f9f9f9;
    margin: 10px 0;
    padding: 15px;
    border-radius: 12px;
    font-size: 18px;
    display: flex;
    justify-content: space-between;
}
.total {
    text-align: right;
    font-size: 28px;
    margin-top: 20px;
    font-family: 'Luckiest Guy', cursive;
}
input[type="submit"] {
    background: orange;
    color: white;
    padding: 12px 25px;
    border-radius: 15px;
    border: none;
    cursor: pointer;
    font-size: 18px;
    font-family: 'Luckiest Guy', cursive;
    box-shadow: 0 4px #666;
    transition: 0.3s ease;
}
input[type="submit"]:hover {
    background: #ff8000;
    transform: translateY(-2px);
}
.empty-cart { text-align: center; font-size: 28px; font-family: 'Luckiest Guy', cursive; }
textarea { width: 80%; padding: 10px; border-radius: 10px; }
select { padding: 10px; border-radius: 10px; }
</style>

</head>
<body>

<header>Checkout</header>

<div class="checkout-container">

<%
    Cart cart = (Cart) session.getAttribute("cart");
    double total = 0;
    String step = request.getParameter("step"); // control step
%>

<% if (cart != null && !cart.getItems().isEmpty()) { %>

<ul>
<% for (CartItem item : cart.getItems().values()) {
    total += item.getTotalPrice();
%>
    <li>
        <span><%= item.getItemName() %> (Qty: <%= item.getQuantity() %>)</span>
        <span> <%= item.getTotalPrice() %></span>
    </li>
<% } %>
</ul>

<div class="total">
    Total Amount: ₹ <%= total %>
</div>

<br><br>

<center>
<% if (step == null) { %>
    <!-- Step 1: Place Order Button -->
    <form method="get" action="checkout.jsp">
        <input type="hidden" name="step" value="address">
        <input type="submit" value="Place Order">
    </form>
<% } else { %>
    <!-- Step 2: Address + Payment -->
    <form action="placeOrder" method="post">
        <label><b>Delivery Address</b></label><br>
        <textarea name="address" rows="4" required></textarea>
        <br><br>
        <label><b>Payment Method</b></label><br>
        <select name="paymentMethod" required>
            <option value="">-- Select Payment --</option>
            <option value="COD">Cash on Delivery</option>
            <option value="PHONEPE">PhonePe</option>
            <option value="PAYTM">Paytm</option>
            <option value="UPI">UPI</option>
            <option value="CARD">Debit / Credit Card</option>
        </select>
        <br><br>
        <input type="submit" value="Confirm Order">
    </form>
<% } %>
</center>

<% } else { %>
    <div class="empty-cart">No items in cart</div>
<% } %>

</div>
</body>
</html>
