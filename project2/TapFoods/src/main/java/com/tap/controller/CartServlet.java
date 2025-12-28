package com.tap.controller;

import com.tapfoods.model.Cart;
import com.tapfoods.model.CartItem;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        if (action == null) {
            response.sendRedirect("menu.jsp");
            return;
        }

        switch (action) {

            case "add":
                addToCart(request, cart);
                break;

            case "update":
                updateCart(request, cart);
                break;

            case "remove":
                removeFromCart(request, cart);
                break;

            case "clear":
                cart.clear();
                break;
        }

        response.sendRedirect("cart.jsp");
    }

    private void addToCart(HttpServletRequest request, Cart cart) {
        int itemId = Integer.parseInt(request.getParameter("itemId"));
        String itemName = request.getParameter("itemName");
        double price = Double.parseDouble(request.getParameter("price"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        CartItem item = new CartItem(itemId, itemName, price, quantity);
        cart.addItem(item);
    }

    private void updateCart(HttpServletRequest request, Cart cart) {
        int itemId = Integer.parseInt(request.getParameter("itemId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        cart.updateItem(itemId, quantity);
    }

    private void removeFromCart(HttpServletRequest request, Cart cart) {
        int itemId = Integer.parseInt(request.getParameter("itemId"));
        cart.removeItem(itemId);
    }
}
