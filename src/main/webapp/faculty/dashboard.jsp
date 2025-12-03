<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.university.model.*, com.university.dao.*, java.util.List, java.text.SimpleDateFormat"%>
<%
    if (session == null || session.getAttribute("userId") == null || 
        !"FACULTY".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    User user = (User) session.getAttribute("user");
    IssueDAO issueDAO = new IssueDAO();
    List<Issue> myIssues = issueDAO.getIssuesByUser(user.getUserId());
    List<Issue> assignedIssues = issueDAO.getAssignedIssues(user.getUserId());
    SimpleDateFormat dateFormat = new SimpleDateFormat("MMM dd, yyyy");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Faculty Dashboard - UIMS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="<%= request.getContextPath() %>/css/custom.css" rel="stylesheet">
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="dashboard.jsp">
                <i class="bi bi-building me-2"></i>University IMS - Faculty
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
                        <a class="nav-link" href="my-issues.jsp">
                            <i class="bi bi-list-ul me-1"></i>My Issues
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="create-issue.jsp">
                            <i class="bi bi-plus-circle me-1"></i>New Issue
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
                <h2 class="mb-4">Faculty Dashboard</h2>
                <p class="text-muted">Welcome back, <%= user.getFullName() %>! | Department: <%= user.getDeptName() %></p>
            </div>
        </div>
        
        <% if (request.getParameter("success") != null) { %>
            <div class="alert alert-success alert-dismissible fade show">
                <i class="bi bi-check-circle me-2"></i>
                <% if ("updated".equals(request.getParameter("success"))) { %>
                    Issue status updated successfully!
                <% } else { %>
                    Operation completed successfully!
                <% } %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>
        
        <!-- Stats Cards -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="card text-white bg-primary">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="card-title">My Issues</h6>
                                <h2 class="mb-0"><%= myIssues.size() %></h2>
                            </div>
                            <i class="bi bi-file-earmark-text" style="font-size: 3rem; opacity: 0.5;"></i>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card text-white bg-info">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="card-title">Assigned to Me</h6>
                                <h2 class="mb-0"><%= assignedIssues.size() %></h2>
                            </div>
                            <i class="bi bi-clipboard-check" style="font-size: 3rem; opacity: 0.5;"></i>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card text-white bg-warning">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="card-title">Pending</h6>
                                <h2 class="mb-0">
                                    <%= assignedIssues.stream()
                                        .filter(i -> "ASSIGNED".equals(i.getStatus()) || "IN_PROGRESS".equals(i.getStatus()))
                                        .count() %>
                                </h2>
                            </div>
                            <i class="bi bi-hourglass-split" style="font-size: 3rem; opacity: 0.5;"></i>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card text-white bg-success">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="card-title">Resolved</h6>
                                <h2 class="mb-0">
                                    <%= assignedIssues.stream()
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
        
        <!-- Assigned Issues -->
        <div class="row">
            <div class="col-12">
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0"><i class="bi bi-clipboard-check me-2"></i>Issues Assigned to Me</h5>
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
                                        <th>Reported By</th>
                                        <th>Date</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% if (assignedIssues.isEmpty()) { %>
                                        <tr>
                                            <td colspan="8" class="text-center py-4">
                                                <i class="bi bi-inbox" style="font-size: 3rem; color: #ccc;"></i>
                                                <p class="mt-2">No issues assigned to you yet</p>
                                            </td>
                                        </tr>
                                    <% } else { 
                                        for (Issue issue : assignedIssues) { 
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
                                                        case "ASSIGNED": statusClass = "info"; break;
                                                        case "IN_PROGRESS": statusClass = "warning"; break;
                                                        case "RESOLVED": statusClass = "success"; break;
                                                        case "CLOSED": statusClass = "secondary"; break;
                                                    }
                                                %>
                                                <span class="badge bg-<%= statusClass %>"><%= issue.getStatus().replace("_", " ") %></span>
                                            </td>
                                            <td><%= issue.getCreatedByName() %></td>
                                            <td><%= dateFormat.format(issue.getCreatedAt()) %></td>
                                            <td>
                                                <a href="<%= request.getContextPath() %>/viewIssue.jsp?id=<%= issue.getIssueId() %>" 
                                                   class="btn btn-sm btn-info me-1" title="View">
                                                    <i class="bi bi-eye"></i>
                                                </a>
                                                <button class="btn btn-sm btn-warning" 
                                                        onclick="updateStatus(<%= issue.getIssueId() %>, '<%= issue.getTitle().replace("'", "\\'") %>')"
                                                        title="Update Status">
                                                    <i class="bi bi-pencil"></i>
                                                </button>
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

    <!-- Update Status Modal -->
    <div class="modal fade" id="statusModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Update Issue Status</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form action="<%= request.getContextPath() %>/updateIssue" method="post">
                    <div class="modal-body">
                        <input type="hidden" name="issueId" id="statusIssueId">
                        <p>Issue: <strong id="statusIssueTitle"></strong></p>
                        
                        <div class="mb-3">
                            <label class="form-label">New Status *</label>
                            <select class="form-select" name="status" required>
                                <option value="IN_PROGRESS">In Progress</option>
                                <option value="RESOLVED">Resolved</option>
                                <option value="REJECTED">Rejected</option>
                            </select>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Resolution Note</label>
                            <textarea class="form-control" name="resolutionNote" rows="4" 
                                      placeholder="Provide details about the resolution or reason for status change..."></textarea>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-primary">Update Status</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function updateStatus(issueId, issueTitle) {
            document.getElementById('statusIssueId').value = issueId;
            document.getElementById('statusIssueTitle').textContent = issueTitle;
            new bootstrap.Modal(document.getElementById('statusModal')).show();
        }
    </script>
</body>
</html>
