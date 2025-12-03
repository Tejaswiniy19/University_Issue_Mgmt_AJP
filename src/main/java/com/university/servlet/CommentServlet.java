package com.university.servlet;

import com.university.dao.CommentDAO;
import com.university.model.Comment;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/comment")
public class CommentServlet extends HttpServlet {
    private CommentDAO commentDAO = new CommentDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        try {
            Integer userId = (Integer) session.getAttribute("userId");
            int issueId = Integer.parseInt(request.getParameter("issueId"));
            String commentText = request.getParameter("commentText");
            
            Comment comment = new Comment();
            comment.setIssueId(issueId);
            comment.setUserId(userId);
            comment.setCommentText(commentText);
            
            boolean success = commentDAO.createComment(comment);
            
            if (success) {
                response.sendRedirect(request.getContextPath() + 
                    "/viewIssue.jsp?id=" + issueId + "&success=1");
            } else {
                response.sendRedirect(request.getContextPath() + 
                    "/viewIssue.jsp?id=" + issueId + "&error=1");
            }
            
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        try {
            int issueId = Integer.parseInt(request.getParameter("issueId"));
            List<Comment> comments = commentDAO.getCommentsByIssue(issueId);
            
            request.setAttribute("comments", comments);
            request.getRequestDispatcher("/viewIssue.jsp").forward(request, response);
            
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}
