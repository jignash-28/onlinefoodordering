package com.tap.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.tapfoods.model.User;
import com.tapfoods.dao.UserDAO;
import com.tapfoods.daoimpl.UserDAOImpl;

@WebServlet("/AddUser")
public class AddUser extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AddUser() {
        super();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form data sent from addUser.jsp
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phonenumber = request.getParameter("phonenumber");
        String password = request.getParameter("password");
        String address = request.getParameter("address");

        // Create User object
        User user = new User();
        user.setUsername(name);
        user.setEmail(email);
        user.setPhonenumber(phonenumber);
        user.setPassword(password);
        user.setAddress(address);

        // Save user using DAO
        UserDAO dao = new UserDAOImpl();
        int result = dao.addUser(user);

        if (result==0) {
            // store success message in session
     

            // redirect to home page
            response.sendRedirect("index.jsp");
        } else {
            // redirect to error page (optional)
            response.sendRedirect("fetchData");
        }
    }
}
