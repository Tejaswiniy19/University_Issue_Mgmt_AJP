<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.university.model.User, java.text.SimpleDateFormat"%>
<%
    if (session == null || session.getAttribute("userId") == null || 
        !"STUDENT".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    User user = (User) session.getAttribute("user");
    
    // Date formatter
    SimpleDateFormat dateFormat = new SimpleDateFormat("MMM dd, yyyy");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard - UIMS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="<%= request.getContextPath() %>/css/custom.css" rel="stylesheet">
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">
                <i class="bi bi-building me-2"></i>University IMS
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
                <h2 class="mb-4">Student Dashboard</h2>
                <p class="text-muted">Welcome back, <%= user.getFullName() %>!</p>
            </div>
        </div>
        
        <!-- Stats Cards -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="card text-white bg-primary">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="card-title">Total Issues</h6>
                                <h2 class="mb-0" id="totalIssues">0</h2>
                            </div>
                            <i class="bi bi-file-earmark-text" style="font-size: 3rem; opacity: 0.5;"></i>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card text-white bg-warning">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="card-title">Open Issues</h6>
                                <h2 class="mb-0" id="openIssues">0</h2>
                            </div>
                            <i class="bi bi-exclamation-circle" style="font-size: 3rem; opacity: 0.5;"></i>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card text-white bg-info">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="card-title">In Progress</h6>
                                <h2 class="mb-0" id="inProgressIssues">0</h2>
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
                                <h2 class="mb-0" id="resolvedIssues">0</h2>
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
                        <h5 class="mb-0">My Recent Issues</h5>
                        <a href="create-issue.jsp" class="btn btn-primary btn-sm">
                            <i class="bi bi-plus-circle me-1"></i>Create New Issue
                        </a>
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
                                        <th>Created</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody id="issuesTableBody">
                                    <tr>
                                        <td colspan="7" class="text-center py-4">
                                            <div class="spinner-border text-primary" role="status">
                                                <span class="visually-hidden">Loading...</span>
                                            </div>
                                            <p class="mt-2">Loading your issues...</p>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script>
        $(document).ready(function() {
            loadDashboardStats();
            loadRecentIssues();
        });
        
        function loadDashboardStats() {
            $.ajax({
                url: '<%= request.getContextPath() %>/issue?action=myIssues',
                method: 'GET',
                success: function(issues) {
                    $('#totalIssues').text(issues.length);
                    
                    const openCount = issues.filter(i => i.status === 'OPEN' || i.status === 'ASSIGNED').length;
                    const inProgressCount = issues.filter(i => i.status === 'IN_PROGRESS').length;
                    const resolvedCount = issues.filter(i => i.status === 'RESOLVED' || i.status === 'CLOSED').length;
                    
                    $('#openIssues').text(openCount);
                    $('#inProgressIssues').text(inProgressCount);
                    $('#resolvedIssues').text(resolvedCount);
                },
                error: function() {
                    console.error('Failed to load statistics');
                    $('#totalIssues, #openIssues, #inProgressIssues, #resolvedIssues').text('N/A');
                }
            });
        }
        
        function loadRecentIssues() {
            $.ajax({
                url: '<%= request.getContextPath() %>/issue?action=myIssues',
                method: 'GET',
                success: function(issues) {
                    const tbody = $('#issuesTableBody');
                    tbody.empty();
                    
                    if (issues.length === 0) {
                        tbody.append('<tr><td colspan="7" class="text-center py-4">' +
                            '<i class="bi bi-inbox" style="font-size: 3rem; color: #ccc;"></i>' +
                            '<p class="mt-2">No issues found. Create your first issue!</p>' +
                            '</td></tr>');
                        return;
                    }
                    
                    issues.slice(0, 10).forEach(function(issue) {
                        const createdDate = new Date(issue.createdAt);
                        const formattedDate = createdDate.toLocaleDateString('en-US', {
                            year: 'numeric',
                            month: 'short',
                            day: 'numeric'
                        });
                        
                        const row = `
                            <tr>
                                <td>#${issue.issueId}</td>
                                <td>${escapeHtml(issue.title)}</td>
                                <td><span class="badge bg-secondary">${issue.category}</span></td>
                                <td>${getPriorityBadge(issue.priority)}</td>
                                <td>${getStatusBadge(issue.status)}</td>
                                <td>${formattedDate}</td>
                                <td>
                                    <a href="<%= request.getContextPath() %>/viewIssue.jsp?id=${issue.issueId}" 
                                       class="btn btn-sm btn-info" title="View Details">
                                        <i class="bi bi-eye"></i>
                                    </a>
                                </td>
                            </tr>
                        `;
                        tbody.append(row);
                    });
                },
                error: function() {
                    $('#issuesTableBody').html(
                        '<tr><td colspan="7" class="text-center py-4 text-danger">' +
                        '<i class="bi bi-exclamation-triangle" style="font-size: 2rem;"></i>' +
                        '<p class="mt-2">Failed to load issues. Please refresh the page.</p>' +
                        '</td></tr>'
                    );
                }
            });
        }
        
        function getPriorityBadge(priority) {
            const colors = {
                'LOW': 'success',
                'MEDIUM': 'warning',
                'HIGH': 'danger',
                'CRITICAL': 'danger'
            };
            return `<span class="badge bg-${colors[priority]}">${priority}</span>`;
        }
        
        function getStatusBadge(status) {
            const colors = {
                'OPEN': 'primary',
                'ASSIGNED': 'info',
                'IN_PROGRESS': 'warning',
                'RESOLVED': 'success',
                'CLOSED': 'secondary',
                'REJECTED': 'danger'
            };
            const displayStatus = status.replace('_', ' ');
            return `<span class="badge bg-${colors[status]}">${displayStatus}</span>`;
        }
        
        function escapeHtml(text) {
            const map = {
                '&': '&amp;',
                '<': '&lt;',
                '>': '&gt;',
                '"': '&quot;',
                "'": '&#039;'
            };
            return text.replace(/[&<>"']/g, m => map[m]);
        }
    </script>
</body>
</html>
