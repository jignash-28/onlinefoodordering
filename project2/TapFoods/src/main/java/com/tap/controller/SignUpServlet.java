package com.tap.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.tapfoods.dao.UserDAO;
import com.tapfoods.daoimpl.UserDAOImpl;
import com.tapfoods.model.User;

@WebServlet("/signUp")
public class SignUpServlet extends HttpServlet {
    
    private UserDAO userDAO;
    
    @Override
    public void init() throws ServletException {
        userDAO = new UserDAOImpl();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get form parameters
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String phonenumber = request.getParameter("phonenumber");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String address = request.getParameter("address");
        
        // Validation
        if (username == null || username.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            phonenumber == null || phonenumber.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            address == null || address.trim().isEmpty()) {
            
            request.setAttribute("errorMessage", "All fields are required!");
            request.getRequestDispatcher("signUp.jsp").forward(request, response);
            return;
        }
        
        // Check if passwords match
        if (!password.equals(confirmPassword)) {
            request.setAttribute("errorMessage", "Passwords do not match!");
            request.getRequestDispatcher("signUp.jsp").forward(request, response);
            return;
        }
        
        // Validate phone number
        if (!phonenumber.matches("[0-9]{10}")) {
            request.setAttribute("errorMessage", "Phone number must be 10 digits!");
            request.getRequestDispatcher("signUp.jsp").forward(request, response);
            return;
        }
        
        // Validate email format
        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")) {
            request.setAttribute("errorMessage", "Invalid email format!");
            request.getRequestDispatcher("signUp.jsp").forward(request, response);
            return;
        }
        
        // Check if user already exists
        try {
            User existingUser = userDAO.getUser(email);
            if (existingUser != null) {
                request.setAttribute("errorMessage", "Email already registered! Please login.");
                request.getRequestDispatcher("signUp.jsp").forward(request, response);
                return;
            }
        } catch (Exception e) {
            // User doesn't exist, continue with registration
        }
        
        // Create new user object
        User newUser = new User();
        newUser.setUsername(username);
        newUser.setEmail(email);
        newUser.setPhonenumber(phonenumber);
        newUser.setPassword(password);
        newUser.setAddress(address);
        
        // Add user to database
        try {
            int result = userDAO.addUser(newUser);
            
            if (result > 0) {
                // Fetch the complete user object from database (to get the userId)
                User registeredUser = userDAO.getUser(email);
                
                // Create new session and invalidate any old session
                HttpSession session = request.getSession(false);
                if (session != null) {
                    session.invalidate();
                }
                
                // Create fresh session
                session = request.getSession(true);
                
                // Store user in session with proper attributes
                session.setAttribute("loggedInUser", registeredUser);
                session.setAttribute("userId", registeredUser.getUserId());
                session.setAttribute("userEmail", registeredUser.getEmail());
                session.setAttribute("username", registeredUser.getUsername());
                
                // Set session timeout (30 minutes)
                session.setMaxInactiveInterval(30 * 60);
                
                // Redirect to home servlet (this will load restaurants)
                response.sendRedirect("home");
            } else {
                // Registration failed
                request.setAttribute("errorMessage", "Registration failed! Please try again.");
                request.getRequestDispatcher("signUp.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("signUp.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Redirect GET requests to the signup page
        response.sendRedirect("signUp.jsp");
    }
}