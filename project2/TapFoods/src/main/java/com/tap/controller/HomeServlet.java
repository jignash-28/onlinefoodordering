package com.tap.controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.tapfoods.dao.RestaurantDAO;
import com.tapfoods.daoimpl.RestaurantDAOImpl;
import com.tapfoods.model.Restaurant;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        RestaurantDAO dao = new RestaurantDAOImpl();
        ArrayList<Restaurant> restaurants = dao.getAllRestaurants();

        HttpSession session = req.getSession();
        session.setAttribute("restaurantList", restaurants);

        req.getRequestDispatcher("home.jsp").forward(req, resp);
    }
}
