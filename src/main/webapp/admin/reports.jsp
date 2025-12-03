<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.university.model.*, com.university.dao.*, java.util.*"%>
<%
    if (session == null || session.getAttribute("userId") == null || 
        !"ADMIN".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    User currentUser = (User) session.getAttribute("user");
    IssueDAO issueDAO = new IssueDAO();
    List<Issue> allIssues = issueDAO.getAllIssues();
    
    // Calculate statistics
    long total = allIssues.size();
    long open = allIssues.stream().filter(i -> "OPEN".equals(i.getStatus())).count();
    long assigned = allIssues.stream().filter(i -> "ASSIGNED".equals(i.getStatus())).count();
    long inProgress = allIssues.stream().filter(i -> "IN_PROGRESS".equals(i.getStatus())).count();
    long resolved = allIssues.stream().filter(i -> "RESOLVED".equals(i.getStatus())).count();
    long closed = allIssues.stream().filter(i -> "CLOSED".equals(i.getStatus())).count();
    long rejected = allIssues.stream().filter(i -> "REJECTED".equals(i.getStatus())).count();
    
    // Priority stats
    long critical = allIssues.stream().filter(i -> "CRITICAL".equals(i.getPriority())).count();
    long high = allIssues.stream().filter(i -> "HIGH".equals(i.getPriority())).count();
    long medium = allIssues.stream().filter(i -> "MEDIUM".equals(i.getPriority())).count();
    long low = allIssues.stream().filter(i -> "LOW".equals(i.getPriority())).count();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reports - UIMS</title>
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
                        <a class="nav-link" href="dashboard.jsp">Dashboard</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="manage-users.jsp">Users</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="assign-issues.jsp">Assign Issues</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="reports.jsp">Reports</a>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" 
                           data-bs-toggle="dropdown">
                            <i class="bi bi-person-circle me-1"></i><%= currentUser.getFullName() %>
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
                <h2 class="mb-4">System Reports</h2>
            </div>
        </div>
        
        <!-- Overall Statistics -->
        <div class="row mb-4">
            <div class="col-12">
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">Overall Statistics</h5>
                    </div>
                    <div class="card-body">
                        <div class="row text-center">
                            <div class="col-md-2">
                                <h3 class="text-primary"><%= total %></h3>
                                <p class="mb-0">Total Issues</p>
                            </div>
                            <div class="col-md-2">
                                <h3 class="text-info"><%= open %></h3>
                                <p class="mb-0">Open</p>
                            </div>
                            <div class="col-md-2">
                                <h3 class="text-warning"><%= assigned %></h3>
                                <p class="mb-0">Assigned</p>
                            </div>
                            <div class="col-md-2">
                                <h3 class="text-orange"><%= inProgress %></h3>
                                <p class="mb-0">In Progress</p>
                            </div>
                            <div class="col-md-2">
                                <h3 class="text-success"><%= resolved %></h3>
                                <p class="mb-0">Resolved</p>
                            </div>
                            <div class="col-md-2">
                                <h3 class="text-secondary"><%= closed %></h3>
                                <p class="mb-0">Closed</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Priority Statistics -->
        <div class="row mb-4">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">Issues by Priority</h5>
                    </div>
                    <div class="card-body">
                        <table class="table">
                            <tbody>
                                <tr>
                                    <td><span class="badge bg-danger">CRITICAL</span></td>
                                    <td class="text-end"><strong><%= critical %></strong></td>
                                    <td>
                                        <div class="progress">
                                            <div class="progress-bar bg-danger" style="width: <%= total > 0 ? (critical * 100.0 / total) : 0 %>%"></div>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td><span class="badge bg-warning">HIGH</span></td>
                                    <td class="text-end"><strong><%= high %></strong></td>
                                    <td>
                                        <div class="progress">
                                            <div class="progress-bar bg-warning" style="width: <%= total > 0 ? (high * 100.0 / total) : 0 %>%"></div>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td><span class="badge bg-info">MEDIUM</span></td>
                                    <td class="text-end"><strong><%= medium %></strong></td>
                                    <td>
                                        <div class="progress">
                                            <div class="progress-bar bg-info" style="width: <%= total > 0 ? (medium * 100.0 / total) : 0 %>%"></div>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td><span class="badge bg-success">LOW</span></td>
                                    <td class="text-end"><strong><%= low %></strong></td>
                                    <td>
                                        <div class="progress">
                                            <div class="progress-bar bg-success" style="width: <%= total > 0 ? (low * 100.0 / total) : 0 %>%"></div>
                                        </div>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">Resolution Rate</h5>
                    </div>
                    <div class="card-body text-center">
                        <h1 class="display-3 text-success">
                            <%= total > 0 ? String.format("%.1f", (resolved + closed) * 100.0 / total) : 0 %>%
                        </h1>
                        <p class="lead">Issues Resolved</p>
                        <p class="text-muted">
                            <%= resolved + closed %> out of <%= total %> total issues
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="<%= request.getContextPath() %>/js/custom.js"></script>
</body>
</html>
