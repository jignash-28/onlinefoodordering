package com.tap.controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.tapfoods.dao.UserDAO;
import com.tapfoods.daoimpl.UserDAOImpl;
import com.tapfoods.model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        
        UserDAO userDAO = new UserDAOImpl();
        User user = userDAO.getUser(email);
        
        if (user != null && password.equals(user.getPassword())) {
            // ✅ Create session and store BOTH user object AND userId
            HttpSession session = req.getSession(true);
            session.setAttribute("loggedInUser", user);
            session.setAttribute("userId", user.getUserId());  // ✅ CRITICAL: Add this line
            session.setAttribute("userName", user.getUsername());
            session.setAttribute("userEmail", user.getEmail());
            
            // Set session timeout (30 minutes)
            session.setMaxInactiveInterval(30 * 60);
            
            System.out.println("✅ Login Success - User ID: " + user.getUserId());
            
            resp.sendRedirect("home");   // redirect to home servlet
        } 
        else {
            req.setAttribute("errorMessage", "Invalid email or password");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        }
    }
    
    // ✅ Also handle GET requests (redirect to login page)
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("login.jsp").forward(req, resp);
    }
}