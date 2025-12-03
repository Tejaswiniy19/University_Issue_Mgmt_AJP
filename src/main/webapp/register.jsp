<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // If already logged in, redirect to dashboard
    if (session != null && session.getAttribute("userId") != null) {
        String role = (String) session.getAttribute("role");
        response.sendRedirect(request.getContextPath() + "/" + role.toLowerCase() + "/dashboard.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - University Issue Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 40px 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .register-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 50px;
            max-width: 700px;
            margin: 0 auto;
            animation: slideUp 0.5s ease;
        }
        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .btn-register {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 14px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }
        .form-control:focus, .form-select:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .password-strength {
            height: 5px;
            border-radius: 3px;
            margin-top: 5px;
            transition: all 0.3s ease;
        }
        .strength-weak { background-color: #dc3545; width: 33%; }
        .strength-medium { background-color: #ffc107; width: 66%; }
        .strength-strong { background-color: #28a745; width: 100%; }
    </style>
</head>
<body>
    <div class="container">
        <div class="register-card">
            <div class="text-center mb-4">
                <i class="bi bi-person-plus-fill text-primary" style="font-size: 4rem;"></i>
                <h2 class="mt-3">Create Your Account</h2>
                <p class="text-muted">Join the University Issue Management System</p>
            </div>
            
            <!-- Error Alert -->
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger alert-dismissible fade show">
                    <i class="bi bi-exclamation-triangle me-2"></i>
                    <%= request.getAttribute("error") %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>
            
            <!-- Registration Form -->
            <form action="<%= request.getContextPath() %>/register" method="post" id="registerForm">
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="fullName" class="form-label">
                            <i class="bi bi-person me-2"></i>Full Name *
                        </label>
                        <input type="text" class="form-control" id="fullName" name="fullName" 
                               placeholder="Enter your full name"
                               value="<%= request.getAttribute("fullName") != null ? request.getAttribute("fullName") : "" %>"
                               required>
                    </div>
                    
                    <div class="col-md-6 mb-3">
                        <label for="username" class="form-label">
                            <i class="bi bi-at me-2"></i>Username *
                        </label>
                        <input type="text" class="form-control" id="username" name="username" 
                               placeholder="Choose a username" minlength="3"
                               value="<%= request.getAttribute("username") != null ? request.getAttribute("username") : "" %>"
                               required>
                        <div class="form-text">Minimum 3 characters</div>
                    </div>
                </div>
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="email" class="form-label">
                            <i class="bi bi-envelope me-2"></i>Email Address *
                        </label>
                        <input type="email" class="form-control" id="email" name="email" 
                               placeholder="your.email@university.edu"
                               value="<%= request.getAttribute("email") != null ? request.getAttribute("email") : "" %>"
                               required>
                    </div>
                    
                    <div class="col-md-6 mb-3">
                        <label for="phone" class="form-label">
                            <i class="bi bi-telephone me-2"></i>Phone Number
                        </label>
                        <input type="tel" class="form-control" id="phone" name="phone" 
                               placeholder="+91 1234567890" pattern="[0-9+\s\-]+"
                               value="<%= request.getAttribute("phone") != null ? request.getAttribute("phone") : "" %>">
                    </div>
                </div>
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="role" class="form-label">
                            <i class="bi bi-shield-check me-2"></i>Role *
                        </label>
                        <select class="form-select" id="role" name="role" required>
                            <option value="">Select Your Role</option>
                            <option value="STUDENT" <%= "STUDENT".equals(request.getAttribute("role")) ? "selected" : "" %>>
                                Student
                            </option>
                            <option value="FACULTY" <%= "FACULTY".equals(request.getAttribute("role")) ? "selected" : "" %>>
                                Faculty
                            </option>
                        </select>
                        <div class="form-text">Admin/HOD accounts are created by administrators</div>
                    </div>
                    
                    <div class="col-md-6 mb-3">
                        <label for="deptId" class="form-label">
                            <i class="bi bi-building me-2"></i>Department *
                        </label>
                        <select class="form-select" id="deptId" name="deptId" required>
                            <option value="">Select Department</option>
                            <option value="1" <%= "1".equals(request.getAttribute("deptId")) ? "selected" : "" %>>
                                Computer Science
                            </option>
                            <option value="2" <%= "2".equals(request.getAttribute("deptId")) ? "selected" : "" %>>
                                Electronics and Communication
                            </option>
                            <option value="3" <%= "3".equals(request.getAttribute("deptId")) ? "selected" : "" %>>
                                Mechanical Engineering
                            </option>
                            <option value="4" <%= "4".equals(request.getAttribute("deptId")) ? "selected" : "" %>>
                                Civil Engineering
                            </option>
                            <option value="5" <%= "5".equals(request.getAttribute("deptId")) ? "selected" : "" %>>
                                Electrical Engineering
                            </option>
                            <option value="6" <%= "6".equals(request.getAttribute("deptId")) ? "selected" : "" %>>
                                Information Technology
                            </option>
                        </select>
                    </div>
                </div>
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="password" class="form-label">
                            <i class="bi bi-lock me-2"></i>Password *
                        </label>
                        <div class="input-group">
                            <input type="password" class="form-control" id="password" name="password" 
                                   placeholder="Enter password" minlength="6" required>
                            <button class="btn btn-outline-secondary" type="button" id="togglePassword1">
                                <i class="bi bi-eye" id="toggleIcon1"></i>
                            </button>
                        </div>
                        <div class="password-strength" id="passwordStrength"></div>
                        <div class="form-text">Minimum 6 characters</div>
                    </div>
                    
                    <div class="col-md-6 mb-3">
                        <label for="confirmPassword" class="form-label">
                            <i class="bi bi-lock-fill me-2"></i>Confirm Password *
                        </label>
                        <div class="input-group">
                            <input type="password" class="form-control" id="confirmPassword" 
                                   name="confirmPassword" placeholder="Re-enter password" required>
                            <button class="btn btn-outline-secondary" type="button" id="togglePassword2">
                                <i class="bi bi-eye" id="toggleIcon2"></i>
                            </button>
                        </div>
                        <div id="passwordMatch" class="form-text"></div>
                    </div>
                </div>
                
                <div class="mb-4">
                    <div class="form-check">
                        <input type="checkbox" class="form-check-input" id="terms" name="terms" required>
                        <label class="form-check-label" for="terms">
                            I agree to the <a href="#" class="text-decoration-none">Terms and Conditions</a> 
                            and <a href="#" class="text-decoration-none">Privacy Policy</a>
                        </label>
                    </div>
                </div>
                
                <div class="d-grid gap-2">
                    <button type="submit" class="btn btn-primary btn-lg btn-register">
                        <i class="bi bi-person-check me-2"></i>Create Account
                    </button>
                </div>
            </form>
            
            <hr class="my-4">
            
            <div class="text-center">
                <p class="text-muted">Already have an account?</p>
                <a href="<%= request.getContextPath() %>/login.jsp" class="btn btn-outline-primary">
                    <i class="bi bi-box-arrow-in-right me-2"></i>Login Here
                </a>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Toggle password visibility
        function setupPasswordToggle(buttonId, inputId, iconId) {
            document.getElementById(buttonId).addEventListener('click', function() {
                const input = document.getElementById(inputId);
                const icon = document.getElementById(iconId);
                
                if (input.type === 'password') {
                    input.type = 'text';
                    icon.classList.remove('bi-eye');
                    icon.classList.add('bi-eye-slash');
                } else {
                    input.type = 'password';
                    icon.classList.remove('bi-eye-slash');
                    icon.classList.add('bi-eye');
                }
            });
        }
        
        setupPasswordToggle('togglePassword1', 'password', 'toggleIcon1');
        setupPasswordToggle('togglePassword2', 'confirmPassword', 'toggleIcon2');
        
        // Password strength indicator
        document.getElementById('password').addEventListener('input', function() {
            const password = this.value;
            const strengthBar = document.getElementById('passwordStrength');
            
            if (password.length === 0) {
                strengthBar.className = 'password-strength';
            } else if (password.length < 6) {
                strengthBar.className = 'password-strength strength-weak';
            } else if (password.length < 10) {
                strengthBar.className = 'password-strength strength-medium';
            } else {
                strengthBar.className = 'password-strength strength-strong';
            }
        });
        
        // Password match validation
        function checkPasswordMatch() {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const matchDiv = document.getElementById('passwordMatch');
            
            if (confirmPassword === '') {
                matchDiv.textContent = '';
                matchDiv.className = 'form-text';
            } else if (password === confirmPassword) {
                matchDiv.textContent = 'Passwords match ✓';
                matchDiv.className = 'form-text text-success';
            } else {
                matchDiv.textContent = 'Passwords do not match ✗';
                matchDiv.className = 'form-text text-danger';
            }
        }
        
        document.getElementById('password').addEventListener('input', checkPasswordMatch);
        document.getElementById('confirmPassword').addEventListener('input', checkPasswordMatch);
        
        // Form validation
        document.getElementById('registerForm').addEventListener('submit', function(e) {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            
            if (password !== confirmPassword) {
                e.preventDefault();
                alert('Passwords do not match!');
                return false;
            }
            
            if (password.length < 6) {
                e.preventDefault();
                alert('Password must be at least 6 characters long!');
                return false;
            }
            
            return true;
        });
    </script>
</body>
</html>
