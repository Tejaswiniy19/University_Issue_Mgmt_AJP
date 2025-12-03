package com.university.servlet;

import com.university.dao.IssueDAO;
import com.university.model.Issue;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/reports")
public class ReportServlet extends HttpServlet {
    private IssueDAO issueDAO = new IssueDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String role = (String) session.getAttribute("role");
        if (!"ADMIN".equals(role) && !"PRINCIPAL".equals(role)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        
        try {
            List<Issue> allIssues = issueDAO.getAllIssues();
            request.setAttribute("issues", allIssues);
            
            // Calculate statistics
            long totalIssues = allIssues.size();
            long openIssues = allIssues.stream()
                .filter(i -> "OPEN".equals(i.getStatus()) || "ASSIGNED".equals(i.getStatus()))
                .count();
            long resolvedIssues = allIssues.stream()
                .filter(i -> "RESOLVED".equals(i.getStatus()) || "CLOSED".equals(i.getStatus()))
                .count();
            
            request.setAttribute("totalIssues", totalIssues);
            request.setAttribute("openIssues", openIssues);
            request.setAttribute("resolvedIssues", resolvedIssues);
            
            request.getRequestDispatcher("/" + role.toLowerCase() + "/reports.jsp")
                   .forward(request, response);
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}
