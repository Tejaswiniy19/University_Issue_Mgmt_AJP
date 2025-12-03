package com.university.dao;

import com.university.model.Issue;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class IssueDAO {
    
    public boolean createIssue(Issue issue) throws SQLException {
        String sql = "INSERT INTO issues (title, description, category, priority, created_by, dept_id, attachment) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            stmt.setString(1, issue.getTitle());
            stmt.setString(2, issue.getDescription());
            stmt.setString(3, issue.getCategory());
            stmt.setString(4, issue.getPriority());
            stmt.setInt(5, issue.getCreatedBy());
            
            if (issue.getDeptId() != null) {
                stmt.setInt(6, issue.getDeptId());
            } else {
                stmt.setNull(6, Types.INTEGER);
            }
            
            stmt.setString(7, issue.getAttachment());
            
            int affectedRows = stmt.executeUpdate();
            
            if (affectedRows > 0) {
                ResultSet rs = stmt.getGeneratedKeys();
                if (rs.next()) {
                    issue.setIssueId(rs.getInt(1));
                }
                return true;
            }
        }
        return false;
    }
    
    public List<Issue> getAllIssues() throws SQLException {
        String sql = "SELECT i.*, " +
                    "u1.full_name as created_by_name, " +
                    "u2.full_name as assigned_to_name, " +
                    "d.dept_name " +
                    "FROM issues i " +
                    "LEFT JOIN users u1 ON i.created_by = u1.user_id " +
                    "LEFT JOIN users u2 ON i.assigned_to = u2.user_id " +
                    "LEFT JOIN departments d ON i.dept_id = d.dept_id " +
                    "ORDER BY i.created_at DESC";
        
        return executeIssueQuery(sql);
    }
    
    public List<Issue> getIssuesByUser(int userId) throws SQLException {
        String sql = "SELECT i.*, " +
                    "u1.full_name as created_by_name, " +
                    "u2.full_name as assigned_to_name, " +
                    "d.dept_name " +
                    "FROM issues i " +
                    "LEFT JOIN users u1 ON i.created_by = u1.user_id " +
                    "LEFT JOIN users u2 ON i.assigned_to = u2.user_id " +
                    "LEFT JOIN departments d ON i.dept_id = d.dept_id " +
                    "WHERE i.created_by = ? " +
                    "ORDER BY i.created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            return executeIssueQuery(stmt);
        }
    }
    
    public List<Issue> getAssignedIssues(int userId) throws SQLException {
        String sql = "SELECT i.*, " +
                    "u1.full_name as created_by_name, " +
                    "u2.full_name as assigned_to_name, " +
                    "d.dept_name " +
                    "FROM issues i " +
                    "LEFT JOIN users u1 ON i.created_by = u1.user_id " +
                    "LEFT JOIN users u2 ON i.assigned_to = u2.user_id " +
                    "LEFT JOIN departments d ON i.dept_id = d.dept_id " +
                    "WHERE i.assigned_to = ? " +
                    "ORDER BY i.priority DESC, i.created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            return executeIssueQuery(stmt);
        }
    }
    
    public List<Issue> getIssuesByDepartment(int deptId) throws SQLException {
        String sql = "SELECT i.*, " +
                    "u1.full_name as created_by_name, " +
                    "u2.full_name as assigned_to_name, " +
                    "d.dept_name " +
                    "FROM issues i " +
                    "LEFT JOIN users u1 ON i.created_by = u1.user_id " +
                    "LEFT JOIN users u2 ON i.assigned_to = u2.user_id " +
                    "LEFT JOIN departments d ON i.dept_id = d.dept_id " +
                    "WHERE i.dept_id = ? " +
                    "ORDER BY i.created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, deptId);
            return executeIssueQuery(stmt);
        }
    }
    
    public Issue getIssueById(int issueId) throws SQLException {
        String sql = "SELECT i.*, " +
                    "u1.full_name as created_by_name, " +
                    "u2.full_name as assigned_to_name, " +
                    "d.dept_name " +
                    "FROM issues i " +
                    "LEFT JOIN users u1 ON i.created_by = u1.user_id " +
                    "LEFT JOIN users u2 ON i.assigned_to = u2.user_id " +
                    "LEFT JOIN departments d ON i.dept_id = d.dept_id " +
                    "WHERE i.issue_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, issueId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return extractIssueFromResultSet(rs);
            }
        }
        return null;
    }
    
    public boolean updateIssue(Issue issue) throws SQLException {
        String sql = "UPDATE issues SET title = ?, description = ?, category = ?, " +
                    "priority = ?, status = ?, assigned_to = ?, dept_id = ?, " +
                    "resolution_note = ?, resolved_at = ? " +
                    "WHERE issue_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, issue.getTitle());
            stmt.setString(2, issue.getDescription());
            stmt.setString(3, issue.getCategory());
            stmt.setString(4, issue.getPriority());
            stmt.setString(5, issue.getStatus());
            
            if (issue.getAssignedTo() != null) {
                stmt.setInt(6, issue.getAssignedTo());
            } else {
                stmt.setNull(6, Types.INTEGER);
            }
            
            if (issue.getDeptId() != null) {
                stmt.setInt(7, issue.getDeptId());
            } else {
                stmt.setNull(7, Types.INTEGER);
            }
            
            stmt.setString(8, issue.getResolutionNote());
            stmt.setTimestamp(9, issue.getResolvedAt());
            stmt.setInt(10, issue.getIssueId());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean assignIssue(int issueId, int assignedTo) throws SQLException {
        String sql = "UPDATE issues SET assigned_to = ?, status = 'ASSIGNED' WHERE issue_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, assignedTo);
            stmt.setInt(2, issueId);
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean updateIssueStatus(int issueId, String status, String resolutionNote) throws SQLException {
        StringBuilder sql = new StringBuilder("UPDATE issues SET status = ?");
        
        if (resolutionNote != null) {
            sql.append(", resolution_note = ?");
        }
        
        if ("RESOLVED".equals(status) || "CLOSED".equals(status)) {
            sql.append(", resolved_at = CURRENT_TIMESTAMP");
        }
        
        sql.append(" WHERE issue_id = ?");
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql.toString())) {
            
            int paramIndex = 1;
            stmt.setString(paramIndex++, status);
            
            if (resolutionNote != null) {
                stmt.setString(paramIndex++, resolutionNote);
            }
            
            stmt.setInt(paramIndex, issueId);
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    private List<Issue> executeIssueQuery(String sql) throws SQLException {
        List<Issue> issues = new ArrayList<>();
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                issues.add(extractIssueFromResultSet(rs));
            }
        }
        return issues;
    }
    
    private List<Issue> executeIssueQuery(PreparedStatement stmt) throws SQLException {
        List<Issue> issues = new ArrayList<>();
        
        try (ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                issues.add(extractIssueFromResultSet(rs));
            }
        }
        return issues;
    }
    
    private Issue extractIssueFromResultSet(ResultSet rs) throws SQLException {
        Issue issue = new Issue();
        issue.setIssueId(rs.getInt("issue_id"));
        issue.setTitle(rs.getString("title"));
        issue.setDescription(rs.getString("description"));
        issue.setCategory(rs.getString("category"));
        issue.setPriority(rs.getString("priority"));
        issue.setStatus(rs.getString("status"));
        issue.setCreatedBy(rs.getInt("created_by"));
        issue.setCreatedByName(rs.getString("created_by_name"));
        issue.setAssignedTo(rs.getObject("assigned_to", Integer.class));
        issue.setAssignedToName(rs.getString("assigned_to_name"));
        issue.setDeptId(rs.getObject("dept_id", Integer.class));
        issue.setDeptName(rs.getString("dept_name"));
        issue.setAttachment(rs.getString("attachment"));
        issue.setResolutionNote(rs.getString("resolution_note"));
        issue.setCreatedAt(rs.getTimestamp("created_at"));
        issue.setUpdatedAt(rs.getTimestamp("updated_at"));
        issue.setResolvedAt(rs.getTimestamp("resolved_at"));
        return issue;
    }
}
