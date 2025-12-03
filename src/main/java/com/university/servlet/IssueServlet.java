package com.university.servlet;

import com.google.gson.Gson;
import com.university.dao.IssueDAO;
import com.university.model.Issue;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/issue")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024) // 5MB
public class IssueServlet extends HttpServlet {
    private IssueDAO issueDAO = new IssueDAO();
    private Gson gson = new Gson();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        try {
            if ("view".equals(action)) {
                viewIssue(request, response);
            } else if ("list".equals(action)) {
                listIssues(request, response);
            } else if ("myIssues".equals(action)) {
                listMyIssues(request, response);
            } else if ("assigned".equals(action)) {
                listAssignedIssues(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, 
                             "Database error occurred");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        try {
            if ("create".equals(action)) {
                createIssue(request, response);
            } else if ("update".equals(action)) {
                updateIssue(request, response);
            } else if ("updateStatus".equals(action)) {
                updateIssueStatus(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, 
                             "Database error occurred");
        }
    }
    
    private void createIssue(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException, ServletException {
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        Integer deptId = (Integer) session.getAttribute("deptId");
        
        Issue issue = new Issue();
        issue.setTitle(request.getParameter("title"));
        issue.setDescription(request.getParameter("description"));
        issue.setCategory(request.getParameter("category"));
        issue.setPriority(request.getParameter("priority"));
        issue.setCreatedBy(userId);
        issue.setDeptId(deptId);
        
        // Handle file upload
        Part filePart = request.getPart("attachment");
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = getFileName(filePart);
            String uploadPath = getServletContext().getRealPath("") + "/uploads";
            java.io.File uploadDir = new java.io.File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();
            
            filePart.write(uploadPath + "/" + fileName);
            issue.setAttachment(fileName);
        }
        
        boolean success = issueDAO.createIssue(issue);
        
        if (success) {
            response.setContentType("application/json");
            response.getWriter().write(gson.toJson(new Response(true, "Issue created successfully", issue.getIssueId())));
        } else {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write(gson.toJson(new Response(false, "Failed to create issue")));
        }
    }
    
    private void updateIssue(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        
        int issueId = Integer.parseInt(request.getParameter("issueId"));
        Issue issue = issueDAO.getIssueById(issueId);
        
        if (issue != null) {
            issue.setTitle(request.getParameter("title"));
            issue.setDescription(request.getParameter("description"));
            issue.setCategory(request.getParameter("category"));
            issue.setPriority(request.getParameter("priority"));
            
            boolean success = issueDAO.updateIssue(issue);
            
            response.setContentType("application/json");
            if (success) {
                response.getWriter().write(gson.toJson(new Response(true, "Issue updated successfully")));
            } else {
                response.getWriter().write(gson.toJson(new Response(false, "Failed to update issue")));
            }
        }
    }
    
    private void updateIssueStatus(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        
        int issueId = Integer.parseInt(request.getParameter("issueId"));
        String status = request.getParameter("status");
        String resolutionNote = request.getParameter("resolutionNote");
        
        boolean success = issueDAO.updateIssueStatus(issueId, status, resolutionNote);
        
        response.setContentType("application/json");
        if (success) {
            response.getWriter().write(gson.toJson(new Response(true, "Status updated successfully")));
        } else {
            response.getWriter().write(gson.toJson(new Response(false, "Failed to update status")));
        }
    }
    
    private void viewIssue(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        
        int issueId = Integer.parseInt(request.getParameter("id"));
        Issue issue = issueDAO.getIssueById(issueId);
        
        request.setAttribute("issue", issue);
        request.getRequestDispatcher("/view-issue.jsp").forward(request, response);
    }
    
    private void listIssues(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        
        List<Issue> issues = issueDAO.getAllIssues();
        
        response.setContentType("application/json");
        response.getWriter().write(gson.toJson(issues));
    }
    
    private void listMyIssues(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        
        List<Issue> issues = issueDAO.getIssuesByUser(userId);
        
        response.setContentType("application/json");
        response.getWriter().write(gson.toJson(issues));
    }
    
    private void listAssignedIssues(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        
        List<Issue> issues = issueDAO.getAssignedIssues(userId);
        
        response.setContentType("application/json");
        response.getWriter().write(gson.toJson(issues));
    }
    
    private String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        String[] tokens = contentDisposition.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return "";
    }
    
    private class Response {
        boolean success;
        String message;
        Integer id;
        
        Response(boolean success, String message) {
            this.success = success;
            this.message = message;
        }
        
        Response(boolean success, String message, Integer id) {
            this.success = success;
            this.message = message;
            this.id = id;
        }
    }
}
