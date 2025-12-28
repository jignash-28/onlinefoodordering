<%@ page import="java.util.*, com.tapfoods.model.*" %>
<%
    // ✅ Clear cart after payment is done
    session.removeAttribute("cart");
    session.removeAttribute("orderPlaced");
    
    // Redirect to order success page
    response.sendRedirect("ordersuccess.jsp");
%>