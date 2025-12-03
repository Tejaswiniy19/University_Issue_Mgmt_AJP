package com.university.servlet;

import com.university.dao.UserDAO;
import com.university.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check if user is already logged in
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("userId") != null) {
            String role = (String) session.getAttribute("role");
            response.sendRedirect(request.getContextPath() + getDashboardUrl(role));
            return;
        }
        
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String remember = request.getParameter("remember");
        
        // Validation
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Username and password are required");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }
        
        try {
            // Authenticate user
            User user = userDAO.authenticateUser(username.trim(), password);
            
            if (user != null && user.isActive()) {
                // Create session
                HttpSession session = request.getSession(true);
                session.setAttribute("user", user);
                session.setAttribute("userId", user.getUserId());
                session.setAttribute("username", user.getUsername());
                session.setAttribute("role", user.getRole());
                session.setAttribute("fullName", user.getFullName());
                session.setAttribute("email", user.getEmail());
                session.setAttribute("deptId", user.getDeptId());
                session.setAttribute("deptName", user.getDeptName());
                session.setMaxInactiveInterval(30 * 60); // 30 minutes
                
                // Remember me functionality
                if ("on".equals(remember)) {
                    Cookie userCookie = new Cookie("rememberedUser", username);
                    userCookie.setMaxAge(7 * 24 * 60 * 60); // 7 days
                    userCookie.setPath(request.getContextPath());
                    response.addCookie(userCookie);
                }
                
                // Log login activity
                System.out.println("User logged in: " + username + " | Role: " + user.getRole());
                
                // Redirect based on role
                String redirectUrl = getDashboardUrl(user.getRole());
                response.sendRedirect(request.getContextPath() + redirectUrl);
                
            } else if (user != null && !user.isActive()) {
                request.setAttribute("error", "Your account has been deactivated. Please contact administrator.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Invalid username or password");
                request.setAttribute("username", username);
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error occurred. Please try again later.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An unexpected error occurred. Please try again.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
    
    /**
     * Get dashboard URL based on user role
     */
    private String getDashboardUrl(String role) {
        if (role == null) return "/login.jsp";
        
        switch (role.toUpperCase()) {
            case "ADMIN":
                return "/admin/dashboard.jsp";
            case "PRINCIPAL":
                return "/principal/dashboard.jsp";
            case "HOD":
                return "/hod/dashboard.jsp";
            case "FACULTY":
                return "/faculty/dashboard.jsp";
            case "STUDENT":
                return "/student/dashboard.jsp";
            default:
                return "/login.jsp";
        }
    }
}
