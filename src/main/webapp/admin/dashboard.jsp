<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.university.model.*, com.university.dao.*, java.util.List, java.text.SimpleDateFormat"%>
<%
    if (session == null || session.getAttribute("userId") == null || 
        !"ADMIN".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    User user = (User) session.getAttribute("user");
    IssueDAO issueDAO = new IssueDAO();
    UserDAO userDAO = new UserDAO();
    List<Issue> allIssues = issueDAO.getAllIssues();
    List<User> allUsers = userDAO.getAllUsers();
    SimpleDateFormat dateFormat = new SimpleDateFormat("MMM dd, yyyy");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - UIMS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="<%= request.getContextPath() %>/css/custom.css" rel="stylesheet">
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="dashboard.jsp">
                <i class="bi bi-building me-2"></i>University IMS - Admin
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="dashboard.jsp">
                            <i class="bi bi-speedometer2 me-1"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="manage-users.jsp">
                            <i class="bi bi-people me-1"></i>Users
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="assign-issues.jsp">
                            <i class="bi bi-clipboard-check me-1"></i>Assign Issues
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="reports.jsp">
                            <i class="bi bi-bar-chart me-1"></i>Reports
                        </a>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" 
                           data-bs-toggle="dropdown">
                            <i class="bi bi-person-circle me-1"></i><%= user.getFullName() %>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <li><a class="dropdown-item" href="<%= request.getContextPath() %>/logout">
                                <i class="bi bi-box-arrow-right me-2"></i>Logout
                            </a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container-fluid mt-4">
        <div class="row">
            <div class="col-12">
                <h2 class="mb-4">Admin Dashboard</h2>
                <p class="text-muted">Welcome back, <%= user.getFullName() %>!</p>
            </div>
        </div>
        
        <% if (request.getParameter("success") != null) { %>
            <div class="alert alert-success alert-dismissible fade show">
                <i class="bi bi-check-circle me-2"></i>
                <% if ("assigned".equals(request.getParameter("success"))) { %>
                    Issue assigned successfully!
                <% } else { %>
                    Operation completed successfully!
                <% } %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>
        
        <!-- Stats Cards -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="card text-white bg-primary stats-card">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="card-title">Total Users</h6>
                                <h2 class="mb-0"><%= allUsers.size() %></h2>
                            </div>
                            <i class="bi bi-people" style="font-size: 3rem; opacity: 0.5;"></i>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card text-white bg-info stats-card">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="card-title">Total Issues</h6>
                                <h2 class="mb-0"><%= allIssues.size() %></h2>
                            </div>
                            <i class="bi bi-file-earmark-text" style="font-size: 3rem; opacity: 0.5;"></i>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card text-white bg-warning stats-card">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="card-title">Pending Issues</h6>
                                <h2 class="mb-0">
                                    <%= allIssues.stream()
                                        .filter(i -> "OPEN".equals(i.getStatus()) || "ASSIGNED".equals(i.getStatus()))
                                        .count() %>
                                </h2>
                            </div>
                            <i class="bi bi-exclamation-circle" style="font-size: 3rem; opacity: 0.5;"></i>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card text-white bg-success stats-card">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="card-title">Resolved Issues</h6>
                                <h2 class="mb-0">
                                    <%= allIssues.stream()
                                        .filter(i -> "RESOLVED".equals(i.getStatus()) || "CLOSED".equals(i.getStatus()))
                                        .count() %>
                                </h2>
                            </div>
                            <i class="bi bi-check-circle" style="font-size: 3rem; opacity: 0.5;"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Recent Issues -->
        <div class="row">
            <div class="col-12">
                <div class="card">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="mb-0"><i class="bi bi-clock-history me-2"></i>Recent Issues</h5>
                        <a href="assign-issues.jsp" class="btn btn-sm btn-light">
                            View All <i class="bi bi-arrow-right ms-2"></i>
                        </a>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Title</th>
                                        <th>Category</th>
                                        <th>Priority</th>
                                        <th>Status</th>
                                        <th>Created By</th>
                                        <th>Assigned To</th>
                                        <th>Date</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% 
                                    List<Issue> recentIssues = allIssues.stream()
                                        .limit(10)
                                        .collect(java.util.stream.Collectors.toList());
                                    
                                    if (recentIssues.isEmpty()) { 
                                    %>
                                        <tr>
                                            <td colspan="9" class="text-center py-4">
                                                <i class="bi bi-inbox" style="font-size: 3rem; color: #ccc;"></i>
                                                <p class="mt-2">No issues found</p>
                                            </td>
                                        </tr>
                                    <% } else { 
                                        for (Issue issue : recentIssues) { 
                                    %>
                                        <tr>
                                            <td>#<%= issue.getIssueId() %></td>
                                            <td><%= issue.getTitle() %></td>
                                            <td><span class="badge bg-secondary"><%= issue.getCategory() %></span></td>
                                            <td>
                                                <% 
                                                    String priorityClass = "";
                                                    switch(issue.getPriority()) {
                                                        case "CRITICAL": priorityClass = "danger"; break;
                                                        case "HIGH": priorityClass = "warning"; break;
                                                        case "MEDIUM": priorityClass = "info"; break;
                                                        case "LOW": priorityClass = "success"; break;
                                                    }
                                                %>
                                                <span class="badge bg-<%= priorityClass %>"><%= issue.getPriority() %></span>
                                            </td>
                                            <td>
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
                                                <span class="badge bg-<%= statusClass %>"><%= issue.getStatus().replace("_", " ") %></span>
                                            </td>
                                            <td><%= issue.getCreatedByName() %></td>
                                            <td><%= issue.getAssignedToName() != null ? issue.getAssignedToName() : "<span class='text-muted'>Not Assigned</span>" %></td>
                                            <td><%= dateFormat.format(issue.getCreatedAt()) %></td>
                                            <td>
                                                <a href="<%= request.getContextPath() %>/viewIssue.jsp?id=<%= issue.getIssueId() %>" 
                                                   class="btn btn-sm btn-info me-1" title="View">
                                                    <i class="bi bi-eye"></i>
                                                </a>
                                                <a href="assign-issues.jsp?id=<%= issue.getIssueId() %>" 
                                                   class="btn btn-sm btn-primary" title="Assign">
                                                    <i class="bi bi-person-plus"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    <% 
                                        } 
                                    } 
                                    %>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="<%= request.getContextPath() %>/js/custom.js"></script>
</body>
</html>
