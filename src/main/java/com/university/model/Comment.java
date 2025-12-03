package com.university.model;

import java.sql.Timestamp;

public class Comment {
    private int commentId;
    private int issueId;
    private int userId;
    private String userName;
    private String commentText;
    private Timestamp createdAt;
    
    // Default Constructor
    public Comment() {
    }
    
    // Parameterized Constructor
    public Comment(int commentId, int issueId, int userId, String commentText) {
        this.commentId = commentId;
        this.issueId = issueId;
        this.userId = userId;
        this.commentText = commentText;
    }
    
    // Getters
    public int getCommentId() {
        return commentId;
    }
    
    public int getIssueId() {
        return issueId;
    }
    
    public int getUserId() {
        return userId;
    }
    
    public String getUserName() {
        return userName;
    }
    
    public String getCommentText() {
        return commentText;
    }
    
    public Timestamp getCreatedAt() {
        return createdAt;
    }
    
    // Setters
    public void setCommentId(int commentId) {
        this.commentId = commentId;
    }
    
    public void setIssueId(int issueId) {
        this.issueId = issueId;
    }
    
    public void setUserId(int userId) {
        this.userId = userId;
    }
    
    public void setUserName(String userName) {
        this.userName = userName;
    }
    
    public void setCommentText(String commentText) {
        this.commentText = commentText;
    }
    
    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
    
    @Override
    public String toString() {
        return "Comment{" +
                "commentId=" + commentId +
                ", issueId=" + issueId +
                ", userId=" + userId +
                ", userName='" + userName + '\'' +
                ", commentText='" + commentText + '\'' +
                ", createdAt=" + createdAt +
                '}';
    }
}
