<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.university.model.*, com.university.dao.*, java.util.List, java.text.SimpleDateFormat"%>
<%
    if (session == null || session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    User currentUser = (User) session.getAttribute("user");
    String issueIdParam = request.getParameter("id");
    
    if (issueIdParam == null || issueIdParam.trim().isEmpty()) {
        response.sendRedirect(request.getContextPath() + "/" + 
            currentUser.getRole().toLowerCase() + "/dashboard.jsp");
        return;
    }
    
    int issueId = Integer.parseInt(issueIdParam);
    
    IssueDAO issueDAO = new IssueDAO();
    CommentDAO commentDAO = new CommentDAO();
    
    Issue issue = issueDAO.getIssueById(issueId);
    List<Comment> comments = commentDAO.getCommentsByIssue(issueId);
    
    if (issue == null) {
        response.sendRedirect(request.getContextPath() + "/" + 
            currentUser.getRole().toLowerCase() + "/dashboard.jsp");
        return;
    }
    
    SimpleDateFormat dateFormat = new SimpleDateFormat("MMM dd, yyyy");
    SimpleDateFormat dateTimeFormat = new SimpleDateFormat("MMM dd, yyyy HH:mm");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Issue #<%= issue.getIssueId() %> - UIMS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="<%= request.getContextPath() %>/css/custom.css" rel="stylesheet">
    <style>
        .issue-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            border-radius: 10px;
            margin-bottom: 30px;
        }
        .info-label {
            font-weight: 600;
            color: #6c757d;
            margin-bottom: 5px;
        }
        .info-value {
            font-size: 1.1rem;
            margin-bottom: 15px;
        }
        .comment-card {
            background: #f8f9fa;
            border-left: 3px solid #667eea;
            padding: 15px;
            margin-bottom: 15px;
            border-radius: 5px;
        }
        .timeline-item {
            padding: 15px 0;
            border-left: 2px solid #e9ecef;
            margin-left: 20px;
            padding-left: 30px;
            position: relative;
        }
        .timeline-item i {
            position: absolute;
            left: -12px;
            background: white;
            padding: 5px;
            border-radius: 50%;
        }
    </style>
</head>
<body>
    <div class="container mt-4">
        <!-- Back Button -->
        <div class="row mb-3">
            <div class="col-12">
                <a href="<%= request.getContextPath() %>/<%= currentUser.getRole().toLowerCase() %>/dashboard.jsp" 
                   class="btn btn-secondary">
                    <i class="bi bi-arrow-left me-2"></i>Back to Dashboard
                </a>
            </div>
        </div>

        <!-- Success Message -->
        <% if ("1".equals(request.getParameter("success"))) { %>
            <div class="alert alert-success alert-dismissible fade show">
                <i class="bi bi-check-circle me-2"></i>Comment posted successfully!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <!-- Issue Header -->
        <div class="issue-header">
            <h2><i class="bi bi-file-earmark-text me-2"></i>Issue #<%= issue.getIssueId() %>: <%= issue.getTitle() %></h2>
            <p class="mb-0"><i class="bi bi-calendar me-2"></i>Created on <%= dateFormat.format(issue.getCreatedAt()) %></p>
        </div>

        <div class="row">
            <!-- Main Issue Details -->
            <div class="col-lg-8">
                <div class="card mb-4">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0"><i class="bi bi-info-circle me-2"></i>Issue Details</h5>
                    </div>
                    <div class="card-body">
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <div class="info-label">Category</div>
                                <div class="info-value">
                                    <span class="badge bg-secondary fs-6"><%= issue.getCategory() %></span>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-label">Priority</div>
                                <div class="info-value">
                                    <% 
                                        String priorityClass = "";
                                        switch(issue.getPriority()) {
                                            case "CRITICAL": priorityClass = "danger"; break;
                                            case "HIGH": priorityClass = "warning"; break;
                                            case "MEDIUM": priorityClass = "info"; break;
                                            case "LOW": priorityClass = "success"; break;
                                        }
                                    %>
                                    <span class="badge bg-<%= priorityClass %> fs-6"><%= issue.getPriority() %></span>
                                </div>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <div class="info-label">Status</div>
                                <div class="info-value">
                                    <% 
                                        String statusClass = "";
                                        switch(issue.getStatus()) {
                                            case "OPEN": statusClass = "primary"; break;
                                            case "ASSIGNED": statusClass = "info"; break;
                                            case "IN_PROGRESS": statusClass = "warning"; break;
                                            case "RESOLVED": statusClass = "success"; break;
                                            case "CLOSED": statusClass = "secondary"; break;
                                            case "REJECTED": statusClass = "danger"; break;
                                        }
                                    %>
                                    <span class="badge bg-<%= statusClass %> fs-6"><%= issue.getStatus().replace("_", " ") %></span>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-label">Department</div>
                                <div class="info-value">
                                    <i class="bi bi-building me-2"></i><%= issue.getDeptName() != null ? issue.getDeptName() : "N/A" %>
                                </div>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <div class="info-label">Created By</div>
                                <div class="info-value">
                                    <i class="bi bi-person me-2"></i><%= issue.getCreatedByName() %>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-label">Assigned To</div>
                                <div class="info-value">
                                    <i class="bi bi-person-check me-2"></i>
                                    <%= issue.getAssignedToName() != null ? issue.getAssignedToName() : 
                                        "<span class='text-muted'>Not Assigned</span>" %>
                                </div>
                            </div>
                        </div>

                        <hr>

                        <div class="mb-3">
                            <div class="info-label">Description</div>
                            <div class="info-value">
                                <p class="lead"><%= issue.getDescription() %></p>
                            </div>
                        </div>

                        <% if (issue.getResolutionNote() != null && !issue.getResolutionNote().isEmpty()) { %>
                            <hr>
                            <div class="mb-3">
                                <div class="info-label"><i class="bi bi-check-circle me-2"></i>Resolution Note</div>
                                <div class="alert alert-success">
                                    <%= issue.getResolutionNote() %>
                                </div>
                            </div>
                        <% } %>
                    </div>
                </div>

                <!-- Comments Section -->
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0">
                            <i class="bi bi-chat-left-text me-2"></i>Comments (<%= comments.size() %>)
                        </h5>
                    </div>
                    <div class="card-body">
                        <% if (comments.isEmpty()) { %>
                            <div class="text-center py-4 text-muted">
                                <i class="bi bi-chat" style="font-size: 3rem;"></i>
                                <p class="mt-2">No comments yet. Be the first to comment!</p>
                            </div>
                        <% } else { %>
                            <% for (Comment comment : comments) { %>
                                <div class="comment-card">
                                    <div class="d-flex justify-content-between align-items-start mb-2">
                                        <strong>
                                            <i class="bi bi-person-circle me-2"></i><%= comment.getUserName() %>
                                        </strong>
                                        <small class="text-muted">
                                            <i class="bi bi-clock me-1"></i>
                                            <%= dateTimeFormat.format(comment.getCreatedAt()) %>
                                        </small>
                                    </div>
                                    <p class="mb-0"><%= comment.getCommentText() %></p>
                                </div>
                            <% } %>
                        <% } %>

                        <!-- Add Comment Form -->
                        <hr class="my-4">
                        <h6><i class="bi bi-plus-circle me-2"></i>Add a Comment</h6>
                        <form action="<%= request.getContextPath() %>/comment" method="post">
                            <input type="hidden" name="issueId" value="<%= issue.getIssueId() %>">
                            <div class="mb-3">
                                <textarea class="form-control" name="commentText" rows="3" 
                                          placeholder="Enter your comment..." required></textarea>
                            </div>
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-send me-2"></i>Post Comment
                            </button>
                        </form>
                    </div>
                </div>
            </div>

            <!-- Sidebar - Timeline & Info -->
            <div class="col-lg-4">
                <div class="card mb-4">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0"><i class="bi bi-clock-history me-2"></i>Issue Timeline</h5>
                    </div>
                    <div class="card-body">
                        <div class="timeline-item">
                            <i class="bi bi-plus-circle text-primary"></i>
                            <strong>Issue Created</strong>
                            <br>
                            <small class="text-muted">
                                <%= dateTimeFormat.format(issue.getCreatedAt()) %>
                            </small>
                            <br>
                            <small>by <%= issue.getCreatedByName() %></small>
                        </div>
                        
                        <% if (issue.getAssignedTo() != null) { %>
                            <div class="timeline-item">
                                <i class="bi bi-person-plus text-info"></i>
                                <strong>Assigned</strong>
                                <br>
                                <small>to <%= issue.getAssignedToName() %></small>
                            </div>
                        <% } %>
                        
                        <% if (issue.getResolvedAt() != null) { %>
                            <div class="timeline-item">
                                <i class="bi bi-check-circle text-success"></i>
                                <strong>Resolved</strong>
                                <br>
                                <small class="text-muted">
                                    <%= dateTimeFormat.format(issue.getResolvedAt()) %>
                                </small>
                            </div>
                        <% } %>
                    </div>
                </div>

                <!-- Quick Stats -->
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0"><i class="bi bi-bar-chart me-2"></i>Quick Stats</h5>
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <div class="d-flex justify-content-between">
                                <span>Comments</span>
                                <strong><%= comments.size() %></strong>
                            </div>
                        </div>
                        <div class="mb-3">
                            <div class="d-flex justify-content-between">
                                <span>Days Open</span>
                                <strong>
                                    <%= (System.currentTimeMillis() - issue.getCreatedAt().getTime()) / (1000 * 60 * 60 * 24) %>
                                </strong>
                            </div>
                        </div>
                        <div class="mb-0">
                            <div class="d-flex justify-content-between">
                                <span>Last Updated</span>
                                <strong>
                                    <%= dateFormat.format(issue.getUpdatedAt()) %>
                                </strong>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
