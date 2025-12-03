package com.university.dao;

import com.university.model.User;
import com.university.util.PasswordUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {
    
    public User authenticateUser(String username, String password) throws SQLException {
        String sql = "SELECT u.*, d.dept_name FROM users u " +
                    "LEFT JOIN departments d ON u.dept_id = d.dept_id " +
                    "WHERE u.username = ? AND u.is_active = TRUE";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, username);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                String hashedPassword = rs.getString("password");
                if (PasswordUtil.verifyPassword(password, hashedPassword)) {
                    return extractUserFromResultSet(rs);
                }
            }
        }
        return null;
    }
    
    public boolean createUser(User user) throws SQLException {
        // CORRECT SQL with full_name
        String sql = "INSERT INTO users (username, password, email, full_name, role, dept_id, phone) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, user.getUsername());
            stmt.setString(2, PasswordUtil.hashPassword(user.getPassword()));
            stmt.setString(3, user.getEmail());
            stmt.setString(4, user.getFullName());  // Uses full_name column
            stmt.setString(5, user.getRole());
            
            if (user.getDeptId() != null) {
                stmt.setInt(6, user.getDeptId());
            } else {
                stmt.setNull(6, Types.INTEGER);
            }
            
            stmt.setString(7, user.getPhone());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    public List<User> getAllUsers() throws SQLException {
        String sql = "SELECT u.*, d.dept_name FROM users u " +
                    "LEFT JOIN departments d ON u.dept_id = d.dept_id " +
                    "ORDER BY u.created_at DESC";
        
        List<User> users = new ArrayList<>();
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                users.add(extractUserFromResultSet(rs));
            }
        }
        return users;
    }
    
    public List<User> getUsersByRole(String role) throws SQLException {
        String sql = "SELECT u.*, d.dept_name FROM users u " +
                    "LEFT JOIN departments d ON u.dept_id = d.dept_id " +
                    "WHERE u.role = ? AND u.is_active = TRUE " +
                    "ORDER BY u.full_name";
        
        List<User> users = new ArrayList<>();
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, role);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                users.add(extractUserFromResultSet(rs));
            }
        }
        return users;
    }
    
    public List<User> getUsersByDepartment(int deptId) throws SQLException {
        String sql = "SELECT u.*, d.dept_name FROM users u " +
                    "LEFT JOIN departments d ON u.dept_id = d.dept_id " +
                    "WHERE u.dept_id = ? AND u.is_active = TRUE " +
                    "ORDER BY u.role, u.full_name";
        
        List<User> users = new ArrayList<>();
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, deptId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                users.add(extractUserFromResultSet(rs));
            }
        }
        return users;
    }
    
    public User getUserById(int userId) throws SQLException {
        String sql = "SELECT u.*, d.dept_name FROM users u " +
                    "LEFT JOIN departments d ON u.dept_id = d.dept_id " +
                    "WHERE u.user_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return extractUserFromResultSet(rs);
            }
        }
        return null;
    }
    
    public boolean updateUser(User user) throws SQLException {
        StringBuilder sql = new StringBuilder("UPDATE users SET ");
        sql.append("email = ?, full_name = ?, role = ?, dept_id = ?, phone = ?, is_active = ?");
        
        if (user.getPassword() != null && !user.getPassword().isEmpty()) {
            sql.append(", password = ?");
        }
        
        sql.append(" WHERE user_id = ?");
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql.toString())) {
            
            int paramIndex = 1;
            stmt.setString(paramIndex++, user.getEmail());
            stmt.setString(paramIndex++, user.getFullName());
            stmt.setString(paramIndex++, user.getRole());
            
            if (user.getDeptId() != null) {
                stmt.setInt(paramIndex++, user.getDeptId());
            } else {
                stmt.setNull(paramIndex++, Types.INTEGER);
            }
            
            stmt.setString(paramIndex++, user.getPhone());
            stmt.setBoolean(paramIndex++, user.isActive());
            
            if (user.getPassword() != null && !user.getPassword().isEmpty()) {
                stmt.setString(paramIndex++, PasswordUtil.hashPassword(user.getPassword()));
            }
            
            stmt.setInt(paramIndex, user.getUserId());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean deleteUser(int userId) throws SQLException {
        String sql = "UPDATE users SET is_active = FALSE WHERE user_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            return stmt.executeUpdate() > 0;
        }
    }
    
    private User extractUserFromResultSet(ResultSet rs) throws SQLException {
        User user = new User();
        user.setUserId(rs.getInt("user_id"));
        user.setUsername(rs.getString("username"));
        user.setPassword(rs.getString("password"));
        user.setEmail(rs.getString("email"));
        user.setFullName(rs.getString("full_name")); // Uses full_name column
        user.setRole(rs.getString("role"));
        user.setDeptId(rs.getObject("dept_id", Integer.class));
        user.setDeptName(rs.getString("dept_name"));
        user.setPhone(rs.getString("phone"));
        user.setActive(rs.getBoolean("is_active"));
        user.setCreatedAt(rs.getTimestamp("created_at"));
        user.setUpdatedAt(rs.getTimestamp("updated_at"));
        return user;
    }
}
