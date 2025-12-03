package com.university.model;

import java.sql.Timestamp;

public class Department {
    private int deptId;
    private String deptName;
    private String deptCode;
    private Timestamp createdAt;
    
    // Default Constructor
    public Department() {
    }
    
    // Parameterized Constructor
    public Department(int deptId, String deptName, String deptCode) {
        this.deptId = deptId;
        this.deptName = deptName;
        this.deptCode = deptCode;
    }
    
    // Getters
    public int getDeptId() {
        return deptId;
    }
    
    public String getDeptName() {
        return deptName;
    }
    
    public String getDeptCode() {
        return deptCode;
    }
    
    public Timestamp getCreatedAt() {
        return createdAt;
    }
    
    // Setters
    public void setDeptId(int deptId) {
        this.deptId = deptId;
    }
    
    public void setDeptName(String deptName) {
        this.deptName = deptName;
    }
    
    public void setDeptCode(String deptCode) {
        this.deptCode = deptCode;
    }
    
    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
    
    @Override
    public String toString() {
        return "Department{" +
                "deptId=" + deptId +
                ", deptName='" + deptName + '\'' +
                ", deptCode='" + deptCode + '\'' +
                '}';
    }
}
