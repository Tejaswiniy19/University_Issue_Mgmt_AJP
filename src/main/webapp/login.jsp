<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // If already logged in, redirect to dashboard
    if (session != null && session.getAttribute("userId") != null) {
        String role = (String) session.getAttribute("role");
        String redirectUrl = "";
        switch(role) {
            case "ADMIN": redirectUrl = "/admin/dashboard.jsp"; break;
            case "PRINCIPAL": redirectUrl = "/principal/dashboard.jsp"; break;
            case "HOD": redirectUrl = "/hod/dashboard.jsp"; break;
            case "FACULTY": redirectUrl = "/faculty/dashboard.jsp"; break;
            case "STUDENT": redirectUrl = "/student/dashboard.jsp"; break;
        }
        if (!redirectUrl.isEmpty()) {
            response.sendRedirect(request.getContextPath() + redirectUrl);
            return;
        }
    }
    
    // Get remembered username from cookie
    String rememberedUser = "";
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie cookie : cookies) {
            if ("rememberedUser".equals(cookie.getName())) {
                rememberedUser = cookie.getValue();
                break;
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - University Issue Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .login-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
            max-width: 1000px;
            width: 100%;
            animation: slideUp 0.5s ease;
        }
        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .login-left {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 60px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        .login-right {
            padding: 60px 50px;
        }
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .btn-login {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 14px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }
        .feature-item {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }
        .feature-icon {
            font-size: 2rem;
            margin-right: 15px;
            opacity: 0.9;
        }
        .role-badge {
            display: inline-block;
            padding: 5px 12px;
            margin: 5px;
            background: rgba(255,255,255,0.2);
            border-radius: 20px;
            font-size: 0.85rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-12">
                <div class="login-card">
                    <div class="row g-0">
                        <!-- Left Side -->
                        <div class="col-md-5 login-left">
                            <div class="text-center mb-4">
                                <i class="bi bi-building" style="font-size: 4rem;"></i>
                            </div>
                            <h2 class="mb-4 text-center">University Issue Management</h2>
                            <p class="text-center mb-4">Streamline issue reporting and resolution across your institution</p>
                            
                            <div class="feature-item">
                                <i class="bi bi-check-circle-fill feature-icon"></i>
                                <div>
                                    <strong>Real-time Tracking</strong>
                                    <p class="mb-0 small">Monitor issues from creation to resolution</p>
                                </div>
                            </div>
                            
                            <div class="feature-item">
                                <i class="bi bi-shield-check feature-icon"></i>
                                <div>
                                    <strong>Role-based Access</strong>
                                    <p class="mb-0 small">Secure authentication for all user types</p>
                                </div>
                            </div>
                            
                            <div class="feature-item">
                                <i class="bi bi-graph-up feature-icon"></i>
                                <div>
                                    <strong>Analytics & Reports</strong>
                                    <p class="mb-0 small">Comprehensive reporting and insights</p>
                                </div>
                            </div>
                            
                            <div class="mt-4 text-center">
                                <p class="mb-2 small">Supported Roles:</p>
                                <div>
                                    <span class="role-badge">Admin</span>
                                    <span class="role-badge">Principal</span>
                                    <span class="role-badge">HOD</span>
                                    <span class="role-badge">Faculty</span>
                                    <span class="role-badge">Student</span>
                                </div>
                            </div>
                        </div>
                        
                        <!-- Right Side -->
                        <div class="col-md-7 login-right">
                            <h3 class="mb-4">Welcome Back!</h3>
                            <p class="text-muted mb-4">Please login to your account</p>
                            
                            <!-- Error Alert -->
                            <% if (request.getAttribute("error") != null) { %>
                                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                    <i class="bi bi-exclamation-triangle me-2"></i>
                                    <%= request.getAttribute("error") %>
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            <% } %>
                            
                            <!-- Success Alert -->
                            <% if (request.getAttribute("success") != null) { %>
                                <div class="alert alert-success alert-dismissible fade show" role="alert">
                                    <i class="bi bi-check-circle me-2"></i>
                                    <%= request.getAttribute("success") %>
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            <% } %>
                            
                            <!-- Login Form -->
                            <form action="<%= request.getContextPath() %>/login" method="post" id="loginForm">
                                <div class="mb-4">
                                    <label for="username" class="form-label">
                                        <i class="bi bi-person me-2"></i>Username
                                    </label>
                                    <input type="text" class="form-control form-control-lg" id="username" 
                                           name="username" placeholder="Enter your username" 
                                           value="<%= request.getAttribute("username") != null ? request.getAttribute("username") : rememberedUser %>"
                                           required autofocus>
                                </div>
                                
                                <div class="mb-4">
                                    <label for="password" class="form-label">
                                        <i class="bi bi-lock me-2"></i>Password
                                    </label>
                                    <div class="input-group">
                                        <input type="password" class="form-control form-control-lg" id="password" 
                                               name="password" placeholder="Enter your password" required>
                                        <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                            <i class="bi bi-eye" id="toggleIcon"></i>
                                        </button>
                                    </div>
                                </div>
                                
                                <div class="mb-4 d-flex justify-content-between align-items-center">
                                    <div class="form-check">
                                        <input type="checkbox" class="form-check-input" id="remember" name="remember"
                                               <%= !rememberedUser.isEmpty() ? "checked" : "" %>>
                                        <label class="form-check-label" for="remember">Remember me</label>
                                    </div>
                                    <a href="#" class="text-decoration-none small">Forgot Password?</a>
                                </div>
                                
                                <button type="submit" class="btn btn-primary btn-lg w-100 btn-login">
                                    <i class="bi bi-box-arrow-in-right me-2"></i>Login
                                </button>
                            </form>
                            
                            <hr class="my-4">
                            
                            <div class="text-center">
                                <p class="text-muted mb-3">Don't have an account?</p>
                                <a href="<%= request.getContextPath() %>/register.jsp" 
                                   class="btn btn-outline-primary btn-lg">
                                    <i class="bi bi-person-plus me-2"></i>Register Now
                                </a>
                            </div>
                            
                            <!-- Demo Credentials -->
                            <div class="mt-4 p-3 bg-light rounded">
                                <p class="mb-2 small text-muted"><strong>Demo Credentials:</strong></p>
                                <table class="table table-sm table-borderless mb-0 small">
                                    <tr>
                                        <td><strong>Admin:</strong></td>
                                        <td>Username: <code>admin</code></td>
                                        <td>Password: <code>admin123</code></td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Toggle password visibility
        document.getElementById('togglePassword').addEventListener('click', function() {
            const passwordInput = document.getElementById('password');
            const toggleIcon = document.getElementById('toggleIcon');
            
            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                toggleIcon.classList.remove('bi-eye');
                toggleIcon.classList.add('bi-eye-slash');
            } else {
                passwordInput.type = 'password';
                toggleIcon.classList.remove('bi-eye-slash');
                toggleIcon.classList.add('bi-eye');
            }
        });
        
        // Form validation
        document.getElementById('loginForm').addEventListener('submit', function(e) {
            const username = document.getElementById('username').value.trim();
            const password = document.getElementById('password').value;
            
            if (username === '' || password === '') {
                e.preventDefault();
                alert('Please enter both username and password');
            }
        });
    </script>
</body>
</html>
