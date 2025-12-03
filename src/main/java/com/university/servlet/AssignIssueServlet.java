package com.university.servlet;

import com.university.dao.IssueDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/assignIssue")
public class AssignIssueServlet extends HttpServlet {
    private IssueDAO issueDAO = new IssueDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String role = (String) session.getAttribute("role");
        if (!"ADMIN".equals(role) && !"HOD".equals(role)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Access denied");
            return;
        }
        
        try {
            int issueId = Integer.parseInt(request.getParameter("issueId"));
            int assignedTo = Integer.parseInt(request.getParameter("assignedTo"));
            
            boolean success = issueDAO.assignIssue(issueId, assignedTo);
            
            if (success) {
                response.sendRedirect(request.getContextPath() + "/" + 
                    role.toLowerCase() + "/dashboard.jsp?success=assigned");
            } else {
                response.sendRedirect(request.getContextPath() + "/" + 
                    role.toLowerCase() + "/dashboard.jsp?error=1");
            }
            
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}
