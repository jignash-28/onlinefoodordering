package com.tap.controller;

import java.io.IOException;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.tapfoods.dao.OrderDAO;
import com.tapfoods.dao.OrderItemDAO;
import com.tapfoods.daoimpl.OrderDAOImpl;
import com.tapfoods.daoimpl.OrderItemDAOImpl;
import com.tapfoods.model.*;

@WebServlet("/placeOrder")
public class PlaceOrder extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check if user is logged in
        Integer userId = null;
        if (session != null) {
            userId = (Integer) session.getAttribute("userId");
        }
        
        if (userId == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        Cart cart = (Cart) session.getAttribute("cart");

        // Validate cart
        if (cart == null || cart.getItems().isEmpty()) {
            resp.sendRedirect("cart.jsp");
            return;
        }

        String paymentMethod = req.getParameter("paymentMethod");

        // Calculate total
        double total = 0;
        for (CartItem item : cart.getItems().values()) {
            total += item.getTotalPrice();
        }

        // Create order
        OrderTable order = new OrderTable(
                userId,
                cart.getRestaurantId(),
                new java.util.Date(),
                total,
                "PLACED",
                paymentMethod
        );

        OrderDAO orderDAO = new OrderDAOImpl();
        int orderId = orderDAO.addOrderAndReturnId(order);

        // Add order items
        OrderItemDAO itemDAO = new OrderItemDAOImpl();
        for (CartItem item : cart.getItems().values()) {
            itemDAO.addOrderItem(new OrderItem(
                    orderId,
                    item.getMenuId(),
                    item.getQuantity(),
                    item.getTotalPrice()
            ));
        }

        // ✅ Store order details in session
        session.setAttribute("lastOrderId", orderId);
        session.setAttribute("lastOrderTotal", total);
        session.setAttribute("lastOrderItems", cart.getItems().values());
        session.setAttribute("lastPaymentMethod", paymentMethod);
        session.setAttribute("orderPlaced", true); // ✅ Flag to indicate order is placed

        // ✅ DON'T clear cart here - let the success page do it
        // session.removeAttribute("cart");  // ❌ Remove this line

        // PAYMENT FLOW
        if ("COD".equalsIgnoreCase(paymentMethod)) {
            resp.sendRedirect("ordersuccess.jsp");
        } else {
            resp.sendRedirect("payment.jsp");
        }
    }
}