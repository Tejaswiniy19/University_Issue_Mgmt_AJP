package com.university.dao;

import com.university.model.Department;  // ← Add this import
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DepartmentDAO {
    
    public List<Department> getAllDepartments() throws SQLException {
        String sql = "SELECT * FROM departments ORDER BY dept_name";
        List<Department> departments = new ArrayList<>();
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Department dept = new Department();
                dept.setDeptId(rs.getInt("dept_id"));
                dept.setDeptName(rs.getString("dept_name"));
                dept.setDeptCode(rs.getString("dept_code"));
                departments.add(dept);
            }
        }
        return departments;
    }
    
    public Department getDepartmentById(int deptId) throws SQLException {
        String sql = "SELECT * FROM departments WHERE dept_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, deptId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                Department dept = new Department();
                dept.setDeptId(rs.getInt("dept_id"));
                dept.setDeptName(rs.getString("dept_name"));
                dept.setDeptCode(rs.getString("dept_code"));
                return dept;
            }
        }
        return null;
    }
    
    public boolean createDepartment(Department dept) throws SQLException {
        String sql = "INSERT INTO departments (dept_name, dept_code) VALUES (?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, dept.getDeptName());
            stmt.setString(2, dept.getDeptCode());
            
            return stmt.executeUpdate() > 0;
        }
    }
}
