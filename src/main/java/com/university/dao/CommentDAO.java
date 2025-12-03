package com.university.dao;

import com.university.model.Comment;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CommentDAO {
    
    public boolean createComment(Comment comment) throws SQLException {
        String sql = "INSERT INTO comments (issue_id, user_id, comment_text) VALUES (?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, comment.getIssueId());
            stmt.setInt(2, comment.getUserId());
            stmt.setString(3, comment.getCommentText());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    public List<Comment> getCommentsByIssue(int issueId) throws SQLException {
        String sql = "SELECT c.*, u.full_name as user_name FROM comments c " +
                    "JOIN users u ON c.user_id = u.user_id " +
                    "WHERE c.issue_id = ? ORDER BY c.created_at ASC";
        
        List<Comment> comments = new ArrayList<>();
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, issueId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Comment comment = new Comment();
                comment.setCommentId(rs.getInt("comment_id"));
                comment.setIssueId(rs.getInt("issue_id"));
                comment.setUserId(rs.getInt("user_id"));
                comment.setUserName(rs.getString("user_name"));
                comment.setCommentText(rs.getString("comment_text"));
                comment.setCreatedAt(rs.getTimestamp("created_at"));
                comments.add(comment);
            }
        }
        return comments;
    }
}
