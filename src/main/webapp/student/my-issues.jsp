<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.university.model.User, com.university.dao.IssueDAO, com.university.model.Issue, java.util.List"%>
<%
    if (session == null || session.getAttribute("userId") == null || 
        !"STUDENT".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    User user = (User) session.getAttribute("user");
    IssueDAO issueDAO = new IssueDAO();
    List<Issue> issues = issueDAO.getIssuesByUser(user.getUserId());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Issues - UIMS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="<%= request.getContextPath() %>/css/custom.css" rel="stylesheet">
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="dashboard.jsp">
                <i class="bi bi-building me-2"></i>University IMS
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="dashboard.jsp">Dashboard</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="my-issues.jsp">My Issues</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="create-issue.jsp">New Issue</a>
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
    <div class="container mt-4">
        <div class="row">
            <div class="col-12">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h2>My Issues</h2>
                    <a href="create-issue.jsp" class="btn btn-primary">
                        <i class="bi bi-plus-circle me-2"></i>Create New Issue
                    </a>
                </div>
            </div>
        </div>

        <% if (request.getParameter("success") != null) { %>
            <div class="alert alert-success alert-dismissible fade show">
                <i class="bi bi-check-circle me-2"></i>Issue created successfully!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <div class="row">
            <div class="col-12">
                <div class="card">
                    <div class="card-header">
                        <div class="row align-items-center">
                            <div class="col-md-6">
                                <h5 class="mb-0">All My Issues</h5>
                            </div>
                            <div class="col-md-6">
                                <input type="text" class="form-control" id="searchInput" 
                                       placeholder="Search issues..." 
                                       onkeyup="filterTable('searchInput', 'issuesTable')">
                            </div>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-hover" id="issuesTable">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Title</th>
                                        <th>Category</th>
                                        <th>Priority</th>
                                        <th>Status</th>
                                        <th>Created Date</th>
                                        <th>Assigned To</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% if (issues.isEmpty()) { %>
                                        <tr>
                                            <td colspan="8" class="text-center py-4">
                                                <i class="bi bi-inbox" style="font-size: 3rem; color: #ccc;"></i>
                                                <p class="mt-2">No issues found. Create your first issue!</p>
                                            </td>
                                        </tr>
                                    <% } else { %>
                                        <% for (Issue issue : issues) { %>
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
                                                <td><%= new java.text.SimpleDateFormat("MMM dd, yyyy").format(issue.getCreatedAt()) %></td>
                                                <td>
                                                    <%= issue.getAssignedToName() != null ? issue.getAssignedToName() : "Not Assigned" %>
                                                </td>
                                                <td>
                                                    <a href="view-issue.jsp?id=<%= issue.getIssueId() %>" 
                                                       class="btn btn-sm btn-info" title="View Details">
                                                        <i class="bi bi-eye"></i>
                                                    </a>
                                                </td>
                                            </tr>
                                        <% } %>
                                    <% } %>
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
