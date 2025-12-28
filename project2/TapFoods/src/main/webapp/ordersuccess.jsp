<%@ page import="java.util.*, com.tapfoods.model.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // ✅ Check if this is a valid order success page visit
    Boolean orderPlaced = (Boolean) session.getAttribute("orderPlaced");
    
    if (orderPlaced == null || !orderPlaced) {
        // If someone directly accesses this page without placing order
        response.sendRedirect("home.jsp");
        return;
    }
    
    // Get order details
    Collection<CartItem> items = (Collection<CartItem>) session.getAttribute("lastOrderItems");
    Double total = (Double) session.getAttribute("lastOrderTotal");
    Integer orderId = (Integer) session.getAttribute("lastOrderId");
    String paymentMethod = (String) session.getAttribute("lastPaymentMethod");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success</title>
<style>
body { 
    font-family: Arial, sans-serif; 
    background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
    padding: 50px; 
    margin: 0;
}
.container { 
    width: 60%; 
    margin: auto; 
    background: white; 
    padding: 40px; 
    border-radius: 20px; 
    text-align: center;
    box-shadow: 0 10px 40px rgba(0,0,0,0.2);
    animation: slideIn 0.5s ease-out;
}
@keyframes slideIn {
    from {
        opacity: 0;
        transform: translateY(-30px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}
.success-icon {
    font-size: 80px;
    color: #28a745;
    animation: bounce 1s;
}
@keyframes bounce {
    0%, 20%, 50%, 80%, 100% {transform: translateY(0);}
    40% {transform: translateY(-20px);}
    60% {transform: translateY(-10px);}
}
h1 { 
    color: #28a745; 
    font-family: 'Luckiest Guy', cursive;
    margin: 20px 0;
}
.order-info {
    background: #f0f8f5;
    padding: 20px;
    border-radius: 10px;
    margin: 20px 0;
    text-align: left;
}
.order-info p {
    margin: 10px 0;
    font-size: 16px;
}
table { 
    width: 100%; 
    border-collapse: collapse; 
    margin-top: 20px; 
}
th, td { 
    border: 1px solid #ddd; 
    padding: 12px; 
    text-align: center; 
}
th { 
    background: #28a745; 
    color: white; 
}
.total { 
    text-align: right; 
    font-size: 24px; 
    margin-top: 15px; 
    color: #28a745;
    font-weight: bold;
}
a { 
    display: inline-block; 
    margin-top: 30px; 
    padding: 15px 40px; 
    background: #FF6600; 
    color: white; 
    text-decoration: none; 
    border-radius: 10px;
    font-size: 18px;
    font-weight: bold;
    transition: all 0.3s;
}
a:hover { 
    background: #ff8000;
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(255, 102, 0, 0.3);
}
.message {
    font-size: 16px;
    color: #666;
    margin: 20px 0;
}
</style>
<link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&display=swap" rel="stylesheet">
</head>
<body>
<div class="container">
<div class="success-icon">✓</div>
<h1>Order Placed Successfully!</h1>
<p class="message">Thank you for your order. Your food will be delivered soon!</p>

<% if(items != null && !items.isEmpty()) { %>

<div class="order-info">
    <p><strong>Order ID:</strong> #<%= orderId %></p>
    <p><strong>Payment Method:</strong> <%= paymentMethod %></p>
    <p><strong>Status:</strong> <span style="color: #28a745; font-weight: bold;">✓ Confirmed</span></p>
    <p><strong>Estimated Delivery:</strong> 30-45 minutes</p>
</div>

<h3 style="color: #333; margin-top: 30px;">Order Details</h3>
<table>
<tr>
    <th>Item</th>
    <th>Quantity</th>
    <th>Price</th>
</tr>
<% for(CartItem item : items) { %>
<tr>
    <td><%= item.getItemName() %></td>
    <td><%= item.getQuantity() %></td>
    <td> <%= item.getTotalPrice() %></td>
</tr>
<% } %>
</table>
<div class="total">Total Paid:  <%= total %></div>

<% } else { %>
<p style="color: red; font-size: 18px;">No order details found!</p>
<% } %>

<a href="home.jsp"> Back to Home</a>
</div>

<%
    // ✅ NOW clear the cart and order data after displaying
    session.removeAttribute("cart");
    session.removeAttribute("orderPlaced");
    // Keep order history for reference
    // session.removeAttribute("lastOrderId");
    // session.removeAttribute("lastOrderTotal");
    // session.removeAttribute("lastOrderItems");
    // session.removeAttribute("lastPaymentMethod");
%>

</body>
