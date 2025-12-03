package com.university.servlet;

import com.university.dao.IssueDAO;
import com.university.model.Issue;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/updateIssue")
public class UpdateIssueServlet extends HttpServlet {
    private IssueDAO issueDAO = new IssueDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        try {
            int issueId = Integer.parseInt(request.getParameter("issueId"));
            String status = request.getParameter("status");
            String resolutionNote = request.getParameter("resolutionNote");
            
            boolean success = issueDAO.updateIssueStatus(issueId, status, resolutionNote);
            
            String role = (String) session.getAttribute("role");
            String redirectPath = "/" + role.toLowerCase() + "/dashboard.jsp";
            
            if (success) {
                response.sendRedirect(request.getContextPath() + redirectPath + "?success=updated");
            } else {
                response.sendRedirect(request.getContextPath() + redirectPath + "?error=1");
            }
            
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}
