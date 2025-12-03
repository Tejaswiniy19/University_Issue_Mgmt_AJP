package com.university.servlet;

import com.university.dao.UserDAO;
import com.university.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.regex.Pattern;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    
    // Email validation pattern
    private static final Pattern EMAIL_PATTERN = Pattern.compile(
        "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
    );
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get form parameters
        String fullName = request.getParameter("fullName");
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String role = request.getParameter("role");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String deptIdStr = request.getParameter("deptId");
        String terms = request.getParameter("terms");
        
        // Validation
        StringBuilder errors = new StringBuilder();
        
        // Required fields validation
        if (fullName == null || fullName.trim().isEmpty()) {
            errors.append("Full name is required. ");
        }
        if (username == null || username.trim().isEmpty()) {
            errors.append("Username is required. ");
        } else if (username.length() < 3) {
            errors.append("Username must be at least 3 characters. ");
        }
        if (email == null || email.trim().isEmpty()) {
            errors.append("Email is required. ");
        } else if (!EMAIL_PATTERN.matcher(email).matches()) {
            errors.append("Invalid email format. ");
        }
        if (role == null || role.trim().isEmpty()) {
            errors.append("Role is required. ");
        }
        if (password == null || password.isEmpty()) {
            errors.append("Password is required. ");
        } else if (password.length() < 6) {
            errors.append("Password must be at least 6 characters. ");
        }
        if (confirmPassword == null || !password.equals(confirmPassword)) {
            errors.append("Passwords do not match. ");
        }
        if (deptIdStr == null || deptIdStr.trim().isEmpty()) {
            errors.append("Department is required. ");
        }
        if (terms == null) {
            errors.append("You must accept the terms and conditions. ");
        }
        
        // Check for validation errors
        if (errors.length() > 0) {
            request.setAttribute("error", errors.toString());
            request.setAttribute("fullName", fullName);
            request.setAttribute("username", username);
            request.setAttribute("email", email);
            request.setAttribute("phone", phone);
            request.setAttribute("role", role);
            request.setAttribute("deptId", deptIdStr);
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        try {
            // Create User object
            User user = new User();
            user.setFullName(fullName.trim());
            user.setUsername(username.trim().toLowerCase());
            user.setEmail(email.trim().toLowerCase());
            user.setPhone(phone != null ? phone.trim() : null);
            user.setRole(role.toUpperCase());
            user.setPassword(password);
            
            if (deptIdStr != null && !deptIdStr.trim().isEmpty()) {
                user.setDeptId(Integer.parseInt(deptIdStr));
            }
            
            // Create user in database
            boolean success = userDAO.createUser(user);
            
            if (success) {
                // Log registration
                System.out.println("New user registered: " + username + " | Role: " + role);
                
                // Redirect to login with success message
                request.setAttribute("success", "Registration successful! Please login with your credentials.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Registration failed. Username or email may already exist.");
                request.setAttribute("fullName", fullName);
                request.setAttribute("username", username);
                request.setAttribute("email", email);
                request.setAttribute("phone", phone);
                request.setAttribute("role", role);
                request.setAttribute("deptId", deptIdStr);
                request.getRequestDispatcher("register.jsp").forward(request, response);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            String errorMsg = "Database error: ";
            if (e.getMessage().contains("Duplicate entry")) {
                if (e.getMessage().contains("username")) {
                    errorMsg += "Username already exists.";
                } else if (e.getMessage().contains("email")) {
                    errorMsg += "Email already exists.";
                } else {
                    errorMsg += "User already exists.";
                }
            } else {
                errorMsg += "Unable to complete registration. Please try again.";
            }
            request.setAttribute("error", errorMsg);
            request.setAttribute("fullName", fullName);
            request.setAttribute("username", username);
            request.setAttribute("email", email);
            request.setAttribute("phone", phone);
            request.setAttribute("role", role);
            request.setAttribute("deptId", deptIdStr);
            request.getRequestDispatcher("register.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid department selection.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An unexpected error occurred. Please try again.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}
