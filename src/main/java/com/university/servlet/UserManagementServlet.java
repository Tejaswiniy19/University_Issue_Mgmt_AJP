package com.university.servlet;

import com.university.dao.UserDAO;
import com.university.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/manageUser")
public class UserManagementServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            if ("create".equals(action)) {
                createUser(request, response);
            } else if ("update".equals(action)) {
                updateUser(request, response);
            } else if ("delete".equals(action)) {
                deleteUser(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
    
    private void createUser(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        
        User user = new User();
        user.setUsername(request.getParameter("username"));
        user.setPassword(request.getParameter("password"));
        user.setEmail(request.getParameter("email"));
        user.setFullName(request.getParameter("fullName"));
        user.setRole(request.getParameter("role"));
        user.setPhone(request.getParameter("phone"));
        
        String deptIdStr = request.getParameter("deptId");
        if (deptIdStr != null && !deptIdStr.isEmpty()) {
            user.setDeptId(Integer.parseInt(deptIdStr));
        }
        
        boolean success = userDAO.createUser(user);
        response.sendRedirect(request.getContextPath() + "/admin/manage-users.jsp?success=" + success);
    }
    
    private void updateUser(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        
        User user = new User();
        user.setUserId(Integer.parseInt(request.getParameter("userId")));
        user.setEmail(request.getParameter("email"));
        user.setFullName(request.getParameter("fullName"));
        user.setRole(request.getParameter("role"));
        user.setPhone(request.getParameter("phone"));
        user.setActive("true".equals(request.getParameter("isActive")));
        
        String deptIdStr = request.getParameter("deptId");
        if (deptIdStr != null && !deptIdStr.isEmpty()) {
            user.setDeptId(Integer.parseInt(deptIdStr));
        }
        
        String password = request.getParameter("password");
        if (password != null && !password.isEmpty()) {
            user.setPassword(password);
        }
        
        boolean success = userDAO.updateUser(user);
        response.sendRedirect(request.getContextPath() + "/admin/manage-users.jsp?updated=" + success);
    }
    
    private void deleteUser(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        
        int userId = Integer.parseInt(request.getParameter("userId"));
        boolean success = userDAO.deleteUser(userId);
        response.sendRedirect(request.getContextPath() + "/admin/manage-users.jsp?deleted=" + success);
    }
}
