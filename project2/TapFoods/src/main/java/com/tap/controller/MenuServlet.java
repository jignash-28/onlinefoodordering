package com.tap.controller;

import com.tapfoods.dao.MenuDAO;
import com.tapfoods.daoimpl.MenuDAOImpl;
import com.tapfoods.model.Menu;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    MenuDAO menuDAO = new MenuDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null || action.equals("list")) {

            List<Menu> list = menuDAO.getAllMenuItems();
            request.setAttribute("menuList", list);
            request.getRequestDispatcher("menuList.jsp").forward(request, response);
        }
        else if (action.equals("edit")) {

            int menuId = Integer.parseInt(request.getParameter("menuId"));
            Menu menu = menuDAO.getMenuItemById(menuId);
            request.setAttribute("menu", menu);
            request.getRequestDispatcher("editMenu.jsp").forward(request, response);
        }
        else if (action.equals("delete")) {

            int menuId = Integer.parseInt(request.getParameter("menuId"));
            menuDAO.deleteMenuItem(menuId);
            response.sendRedirect("menu?action=list");
        }
        else if (action.equals("add")) {

            response.sendRedirect("addMenu.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action.equals("add")) {
            addMenu(request);
        }
        else if (action.equals("update")) {
            updateMenu(request);
        }

        response.sendRedirect("menu?action=list");
    }

    private void addMenu(HttpServletRequest request) {
        int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
        String itemName = request.getParameter("itemName");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        boolean isAvailable = Boolean.parseBoolean(request.getParameter("isAvailable"));

        Menu menu = new Menu(restaurantId, itemName, description, price, isAvailable);
        menuDAO.addMenuItem(menu);
    }

    private void updateMenu(HttpServletRequest request) {
        int menuId = Integer.parseInt(request.getParameter("menuId"));
        String itemName = request.getParameter("itemName");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        boolean isAvailable = Boolean.parseBoolean(request.getParameter("isAvailable"));

        Menu menu = new Menu(menuId, 0, itemName, description, price, isAvailable);
        menuDAO.updateMenuItem(menu);
    }
}
