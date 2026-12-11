<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>login | own_web</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/login.css"/>
</head>
<body>
<!-- ================= NAVBAR ================= -->
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">
            🌱 AgriWork
        </a>
    </div>
</nav>

<!-- ================= LOGIN SECTION ================= -->
<div class="container d-flex align-items-center justify-content-center" style="min-height: 90vh;">
    <div class="col-md-5 col-lg-4">
        <div class="login-card p-4">
            <div class="text-center mb-4">
                <h3 class="brand">Login</h3>
                <p class="text-muted">Access your AgriWork account</p>
            </div>

            <form action="login_controler.jsp" method="post">
                <!-- Login -->
                <div class="mb-3">
                    <label class="form-label">Login</label> 
                    <select class="form-select" id="role" name="role" required>
                        <option value="">-- Select Role --</option>
                        <option value="admin">Admin</option>
                        <option value="vendor">Vendor</option>
                        <option value="farmer">Farmer</option>
                    </select>
                </div>

                <div class="mb-3">
                    <label class="form-label">Email </label>
                    <input type="Email" name="Email" class="form-control" id="Email" placeholder="Enter Email" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <input type="password"  name="password" class="form-control" id="password" placeholder="Enter password" required>
                </div>

                <div class="d-flex justify-content-between mb-3">
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="remember">
                        <label class="form-check-label" for="remember">
                            Remember me
                        </label>
                    </div>
                    <a href="login_controler.jsp" class="text-success text-decoration-none">Forgot password?</a>
                </div>

                <input type="submit" value="login"class="btn btn-success w-100">
                  
            </form>

            <hr>

            <p class="text-center mb-0">
                Don’t have an account?
                <a href="registration.jsp" class="text-success fw-bold text-decoration-none">
                    Register 
                </a>
                
                
                 
            </p>
        </div>
    </div>
</div>

<!-- ================= JS LOGIC ================= -->
<script>
    document.getElementById("loginForm").addEventListener("submit", function (e) {
        e.preventDefault();

        const role = document.getElementById("role").value;
        const email = document.getElementById("email").value;
        const password = document.getElementById("password").value;

        if (!role) {
            alert("Please select Login As role");
            return;
        }

        /* ===========================
           REAL-TIME PROJECT NOTE
           ---------------------------
           Here you will call backend API:
           POST /api/login
           body: { role, email, password }
           =========================== */

        // Temporary role-based redirect (frontend simulation)
        switch (role) {
            case "admin":
                window.location.href = "admin-dashboard.html";
                break;

            case "vendor":
                window.location.href = "vendor-dashboard.html";
                break;

            case "farmer":
                window.location.href = "farmer-dashboard.html";
                break;

            default:
                alert("Invalid role selected");
        }
    });
</script>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>



</body>
</html>