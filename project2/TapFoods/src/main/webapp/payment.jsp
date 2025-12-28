<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.tapfoods.model.*" %>
<%
    // Check if this is a valid payment page visit
    Boolean orderPlaced = (Boolean) session.getAttribute("orderPlaced");
    
    if (orderPlaced == null || !orderPlaced) {
        response.sendRedirect("home.jsp");
        return;
    }
    
    // Get order details from session
    String paymentMethod = (String) session.getAttribute("lastPaymentMethod");
    Double total = (Double) session.getAttribute("lastOrderTotal");
    Integer orderId = (Integer) session.getAttribute("lastOrderId");
    Collection<CartItem> items = (Collection<CartItem>) session.getAttribute("lastOrderItems");
    
    if(paymentMethod == null || paymentMethod.isEmpty()) {
        paymentMethod = "UPI";
    }
    
    // Your UPI Details
    String myUpiId = "7893033988@ybl";
    String myName = "Food Delivery";
    
    // Payment method icon
    String paymentIcon = "💳";
    if(paymentMethod.equalsIgnoreCase("PhonePe")) {
        paymentIcon = "📱";
    } else if(paymentMethod.equalsIgnoreCase("Paytm")) {
        paymentIcon = "💰";
    } else if(paymentMethod.equalsIgnoreCase("UPI")) {
        paymentIcon = "🏦";
    } else if(paymentMethod.equalsIgnoreCase("GooglePay")) {
        paymentIcon = "🔷";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Payment - Order #<%= orderId %></title>
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body { 
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 30px 15px;
    min-height: 100vh;
}

.container { 
    max-width: 900px;
    margin: 0 auto; 
    background: white; 
    padding: 35px; 
    border-radius: 20px; 
    box-shadow: 0 15px 50px rgba(0,0,0,0.3);
}

h2 { 
    color: #FF6600; 
    text-align: center;
    margin-bottom: 30px;
    font-size: 32px;
    font-weight: bold;
}

.payment-info {
    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
    padding: 20px;
    border-radius: 12px;
    margin-bottom: 25px;
    box-shadow: 0 3px 10px rgba(0,0,0,0.1);
}

.payment-info p {
    margin: 10px 0;
    font-size: 16px;
    color: #333;
    font-weight: 500;
}

.order-summary {
    margin: 30px 0;
}

.order-summary h3 {
    color: #333;
    margin-bottom: 15px;
    font-size: 22px;
    border-bottom: 3px solid #FF6600;
    padding-bottom: 10px;
}

table { 
    width: 100%; 
    border-collapse: collapse; 
    margin-top: 15px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.08);
    border-radius: 8px;
    overflow: hidden;
}

th, td { 
    padding: 15px; 
    text-align: center;
    border-bottom: 1px solid #eee;
}

th { 
    background: linear-gradient(135deg, #FF6600 0%, #ff8000 100%);
    color: white; 
    font-weight: 600;
    font-size: 16px;
}

td {
    background: white;
    font-size: 15px;
    color: #555;
}

tr:last-child td {
    border-bottom: none;
}

tr:hover td {
    background: #f9f9f9;
}

.total { 
    text-align: right; 
    font-size: 26px; 
    margin-top: 20px; 
    color: #FF6600;
    font-weight: bold;
    padding: 18px;
    background: linear-gradient(135deg, #fff3e0 0%, #ffe0b2 100%);
    border-radius: 10px;
    border: 2px solid #FF6600;
}

.payment-method {
    text-align: center;
    margin: 35px 0;
    padding: 25px;
    background: linear-gradient(135deg, #e3f2fd 0%, #bbdefb 100%);
    border-radius: 15px;
}

.payment-icon {
    font-size: 70px;
    margin-bottom: 15px;
}

.payment-method h3 {
    font-size: 28px;
    color: #1976d2;
    font-weight: bold;
    margin-top: 10px;
}

.upi-details {
    background: linear-gradient(135deg, #fff9c4 0%, #fff59d 100%);
    padding: 30px;
    border-radius: 15px;
    border: 3px solid #fbc02d;
    margin: 30px 0;
    box-shadow: 0 5px 20px rgba(251, 192, 45, 0.3);
}

.upi-details h3 {
    margin: 0 0 20px 0;
    color: #f57c00;
    font-size: 22px;
    text-align: center;
}

.detail-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin: 15px 0;
    padding: 12px 15px;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

.detail-label {
    font-weight: 600;
    color: #555;
    font-size: 16px;
}

.detail-value {
    font-weight: bold;
    color: #333;
    font-size: 16px;
}

.upi-id-box {
    background: white;
    padding: 20px;
    border-radius: 12px;
    font-family: 'Courier New', monospace;
    font-size: 22px;
    font-weight: bold;
    color: #d32f2f;
    border: 3px dashed #d32f2f;
    text-align: center;
    margin: 20px 0;
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 15px;
    flex-wrap: wrap;
    box-shadow: 0 3px 15px rgba(211, 47, 47, 0.2);
}

.copy-btn {
    background: linear-gradient(135deg, #d32f2f 0%, #f44336 100%);
    color: white;
    border: none;
    padding: 12px 25px;
    border-radius: 8px;
    cursor: pointer;
    font-size: 15px;
    font-weight: bold;
    transition: all 0.3s;
    box-shadow: 0 4px 12px rgba(211, 47, 47, 0.3);
}

.copy-btn:hover {
    background: linear-gradient(135deg, #c62828 0%, #e53935 100%);
    transform: translateY(-2px);
    box-shadow: 0 6px 18px rgba(211, 47, 47, 0.4);
}

.qr-section {
    text-align: center;
    margin: 40px 0;
    background: linear-gradient(135deg, #f3e5f5 0%, #e1bee7 100%);
    padding: 40px 30px;
    border-radius: 20px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.15);
    border: 3px solid #ab47bc;
}

.qr-section h3 {
    color: #6a1b9a;
    margin-bottom: 15px;
    font-size: 26px;
    font-weight: bold;
}

.qr-section p {
    font-size: 17px;
    color: #555;
    margin-bottom: 30px;
    line-height: 1.6;
}

.qr-code-container {
    display: inline-block;
    padding: 25px;
    background: white;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    border: 5px solid #ab47bc;
}

.qr-code-container img {
    display: block;
    max-width: 300px;
    width: 100%;
    height: auto;
    border-radius: 10px;
}

.qr-error {
    color: #d32f2f;
    font-size: 16px;
    padding: 15px;
    background: #ffebee;
    border-radius: 8px;
    border-left: 4px solid #d32f2f;
    display: none;
}

.instructions {
    background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%);
    padding: 30px;
    border-radius: 15px;
    border: 3px solid #66bb6a;
    margin: 30px 0;
    box-shadow: 0 5px 20px rgba(102, 187, 106, 0.3);
}

.instructions strong {
    font-size: 20px;
    color: #2e7d32;
    display: block;
    margin-bottom: 20px;
}

.instructions ol {
    margin: 20px 0;
    padding-left: 25px;
}

.instructions li {
    margin: 15px 0;
    font-size: 16px;
    color: #424242;
    line-height: 1.8;
    padding-left: 10px;
}

input[type="submit"] { 
    padding: 20px 40px; 
    font-size: 20px; 
    border-radius: 12px; 
    border: none; 
    background: linear-gradient(135deg, #43a047 0%, #66bb6a 100%);
    color: white; 
    cursor: pointer;
    width: 100%;
    margin-top: 30px;
    font-weight: bold;
    transition: all 0.3s;
    box-shadow: 0 6px 20px rgba(67, 160, 71, 0.4);
}

input[type="submit"]:hover { 
    background: linear-gradient(135deg, #388e3c 0%, #4caf50 100%);
    transform: translateY(-3px);
    box-shadow: 0 10px 30px rgba(67, 160, 71, 0.5);
}

.toast {
    position: fixed;
    top: 30px;
    right: 30px;
    background: linear-gradient(135deg, #43a047 0%, #66bb6a 100%);
    color: white;
    padding: 18px 30px;
    border-radius: 12px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.3);
    display: none;
    z-index: 9999;
    font-size: 17px;
    font-weight: 600;
}

@media (max-width: 768px) {
    body {
        padding: 15px 10px;
    }
    
    .container {
        padding: 20px;
    }
    
    h2 {
        font-size: 24px;
    }
    
    .qr-code-container {
        padding: 15px;
    }
    
    .qr-code-container img {
        max-width: 250px;
    }
    
    .upi-id-box {
        flex-direction: column;
        font-size: 18px;
    }
    
    table {
        font-size: 13px;
    }
    
    th, td {
        padding: 10px 8px;
    }
    
    .payment-icon {
        font-size: 50px;
    }
    
    .payment-method h3 {
        font-size: 22px;
    }
}
</style>
</head>
<body>

<div id="toast" class="toast">✓ UPI ID Copied!</div>

<div class="container">

<h2>💳 Complete Your Payment</h2>

<div class="payment-info">
    <p><strong>📋 Order ID:</strong> #<%= orderId %></p>
    <p><strong>💰 Payment Method:</strong> <%= paymentMethod %></p>
    <p><strong>📅 Date:</strong> <%= new java.text.SimpleDateFormat("dd-MMM-yyyy hh:mm a").format(new java.util.Date()) %></p>
</div>

<div class="order-summary">
    <h3>🛒 Order Summary</h3>
    <% if(items != null && !items.isEmpty()) { %>
    <table>
        <thead>
            <tr>
                <th>Item Name</th>
                <th>Quantity</th>
                <th>Price</th>
            </tr>
        </thead>
        <tbody>
            <% for(CartItem item : items) { %>
            <tr>
                <td><%= item.getItemName() %></td>
                <td><%= item.getQuantity() %></td>
                <td>Rs. <%= String.format("%.2f", item.getTotalPrice()) %></td>
            </tr>
            <% } %>
        </tbody>
    </table>
    <div class="total">💵 Total Amount to Pay: Rs. <%= String.format("%.2f", total) %></div>
    <% } %>
</div>

<div class="payment-method">
    <div class="payment-icon"><%= paymentIcon %></div>
    <h3>Pay using <%= paymentMethod %></h3>
</div>

<div class="upi-details">
    <h3>💳 UPI Payment Information</h3>
    
    <div class="detail-row">
        <span class="detail-label">👤 Payee Name:</span>
        <span class="detail-value"><%= myName %></span>
    </div>
    
    <div class="detail-row">
        <span class="detail-label">💰 Amount:</span>
        <span class="detail-value">Rs. <%= String.format("%.2f", total) %></span>
    </div>
    
    <p style="text-align: center; font-weight: 600; color: #f57c00; margin: 20px 0 10px 0; font-size: 18px;">
        UPI ID:
    </p>
    <div class="upi-id-box">
        <span id="upiId"><%= myUpiId %></span>
        <button class="copy-btn" onclick="copyUPI()">📋 Copy</button>
    </div>
</div>

<div class="qr-section">
    <h3>📱 Scan QR Code to Pay</h3>
    <p>
        Open <strong>PhonePe, Paytm, Google Pay</strong> or any UPI app<br>
        and scan this QR code to make instant payment
    </p>
    
    <div class="qr-code-container">
        <img src="<%= request.getContextPath() %>/images/qr.png" 
             alt="Payment QR Code" 
             onerror="this.style.display='none'; document.getElementById('qrError').style.display='block';">
    </div>
    
    <div id="qrError" class="qr-error">
        ⚠️ QR Code image not found. Please ensure payment-qr.png is in the images folder.
    </div>
</div>

<div class="instructions">
    <strong>📝 How to Complete Payment:</strong>
    <ol>
        <li><strong>Scan QR Code:</strong> Open your UPI app and scan the code above</li>
        <li><strong>Or Copy UPI ID:</strong> Click Copy button and paste in your app</li>
        <li><strong>Enter Amount:</strong> Rs. <%= String.format("%.2f", total) %></li>
        <li><strong>Complete Payment</strong> and verify the transaction</li>
        <li><strong>Click "Payment Done"</strong> button below after payment</li>
    </ol>
</div>

<form action="paymentSuccess.jsp" method="post">
    <input type="submit" value="✓ I Have Completed Payment">
</form>

</div>

<script>
function copyUPI() {
    const upiId = "<%= myUpiId %>";
    
    if (navigator.clipboard && window.isSecureContext) {
        navigator.clipboard.writeText(upiId).then(function() {
            showToast();
        }).catch(function(err) {
            fallbackCopy(upiId);
        });
    } else {
        fallbackCopy(upiId);
    }
}

function fallbackCopy(text) {
    const textArea = document.createElement("textarea");
    textArea.value = text;
    textArea.style.position = "fixed";
    textArea.style.left = "-9999px";
    document.body.appendChild(textArea);
    textArea.select();
    
    try {
        document.execCommand('copy');
        showToast();
    } catch (err) {
        alert('UPI ID: ' + text);
    }
    
    document.body.removeChild(textArea);
}

function showToast() {
    const toast = document.getElementById('toast');
    toast.style.display = 'block';
    setTimeout(function() {
        toast.style.display = 'none';
    }, 3000);
}
</script>

</body>
</html>