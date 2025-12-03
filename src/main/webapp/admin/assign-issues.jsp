<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.university.model.*, com.university.dao.*, java.util.List"%>
<%
    if (session == null || session.getAttribute("userId") == null || 
        !"ADMIN".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    User currentUser = (User) session.getAttribute("user");
    IssueDAO issueDAO = new IssueDAO();
    UserDAO userDAO = new UserDAO();
    List<Issue> allIssues = issueDAO.getAllIssues();
    List<User> facultyUsers = userDAO.getUsersByRole("FACULTY");
    List<User> hodUsers = userDAO.getUsersByRole("HOD");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Assign Issues - UIMS</title>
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
                        <a class="nav-link active" href="assign-issues.jsp">Assign Issues</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="reports.jsp">Reports</a>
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
                <h2 class="mb-4">Assign Issues</h2>
            </div>
        </div>

        <% if (request.getParameter("success") != null && "assigned".equals(request.getParameter("success"))) { %>
            <div class="alert alert-success alert-dismissible fade show">
                <i class="bi bi-check-circle me-2"></i>Issue assigned successfully!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <!-- Issues Table -->
        <div class="row">
            <div class="col-12">
                <div class="card">
                    <div class="card-header">
                        <div class="row align-items-center">
                            <div class="col-md-6">
                                <h5 class="mb-0">All Issues</h5>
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
                                        <th>Created By</th>
                                        <th>Department</th>
                                        <th>Assigned To</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (Issue issue : allIssues) { %>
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
                                            <td><%= issue.getDeptName() != null ? issue.getDeptName() : "N/A" %></td>
                                            <td>
                                                <%= issue.getAssignedToName() != null ? issue.getAssignedToName() : 
                                                    "<span class='text-danger'>Not Assigned</span>" %>
                                            </td>
                                            <td>
                                                <button class="btn btn-sm btn-primary" 
                                                        onclick="showAssignModal(<%= issue.getIssueId() %>, '<%= issue.getTitle() %>')">
                                                    <i class="bi bi-person-plus"></i> Assign
                                                </button>
                                            </td>
                                        </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Assign Modal -->
    <div class="modal fade" id="assignModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Assign Issue</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form action="<%= request.getContextPath() %>/assignIssue" method="post">
                    <div class="modal-body">
                        <input type="hidden" name="issueId" id="assignIssueId">
                        <p>Issue: <strong id="assignIssueTitle"></strong></p>
                        
                        <div class="mb-3">
                            <label class="form-label">Assign To *</label>
                            <select class="form-select" name="assignedTo" required>
                                <option value="">Select User</option>
                                <optgroup label="HODs">
                                    <% for (User hod : hodUsers) { %>
                                        <option value="<%= hod.getUserId() %>">
                                            <%= hod.getFullName() %> - <%= hod.getDeptName() %>
                                        </option>
                                    <% } %>
                                </optgroup>
                                <optgroup label="Faculty">
                                    <% for (User faculty : facultyUsers) { %>
                                        <option value="<%= faculty.getUserId() %>">
                                            <%= faculty.getFullName() %> - <%= faculty.getDeptName() %>
                                        </option>
                                    <% } %>
                                </optgroup>
                            </select>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-primary">Assign Issue</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="<%= request.getContextPath() %>/js/custom.js"></script>
    <script>
        function showAssignModal(issueId, issueTitle) {
            document.getElementById('assignIssueId').value = issueId;
            document.getElementById('assignIssueTitle').textContent = issueTitle;
            new bootstrap.Modal(document.getElementById('assignModal')).show();
        }
    </script>
</body>
</html>
