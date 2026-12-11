<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>adminlogin | owm_web</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

</head>
<body>
<!-- NAVBAR -->
<nav class="navbar navbar-dark bg-success">
    <div class="container">
        <span class="navbar-brand fw-bold">
            🌱 AgriWork - Admin
        </span>
    </div>
</nav>

<!-- LOGIN SECTION -->
<div class="container d-flex align-items-center justify-content-center" style="min-height: 90vh;">
    
    <div class="col-md-5 col-lg-4">
        <div class="login-card">

            <div class="text-center mb-4">
                <h3 class="brand">Admin Login</h3>
                <p class="text-muted">Secure access to admin panel</p>
            </div>

            <form id="adminLoginForm">

                <!-- Username -->
                <div class="mb-3">
                    <label class="form-label">Admin Email</label>
                    <input type="email" class="form-control" id="email" placeholder="Enter admin email" required>
                </div>

                <!-- Password -->
                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <div class="input-group">
                        <input type="password" class="form-control" id="password" placeholder="Enter password" required>
                        <span class="input-group-text" onclick="togglePassword()">
                            <i class="bi bi-eye" id="eyeIcon"></i>
                        </span>
                    </div>
                </div>

                <!-- Options -->
                <div class="d-flex justify-content-between mb-3">
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox">
                        <label class="form-check-label">Remember me</label>
                    </div>
                    <a href="#" class="text-success text-decoration-none">Forgot Password?</a>
                </div>

                <!-- Login Button -->
                <button type="submit" class="btn btn-success w-100">
                    Login
                </button>

            </form>

            <hr>

            <p class="text-center text-muted">
                Admin access only 🔐
            </p>

        </div>
    </div>

</div>

<!-- JS -->
<script>
// Toggle Password
function togglePassword() {
    const pass = document.getElementById("password");
    const icon = document.getElementById("eyeIcon");

    if (pass.type === "password") {
        pass.type = "text";
        icon.classList.remove("bi-eye");
        icon.classList.add("bi-eye-slash");
    } else {
        pass.type = "password";
        icon.classList.remove("bi-eye-slash");
        icon.classList.add("bi-eye");
    }
}

// Login Submit
document.getElementById("adminLoginForm").addEventListener("submit", function(e) {
    e.preventDefault();

    const email = document.getElementById("email").value;
    const password = document.getElementById("password").value;

    // 🔴 Replace with backend authentication
    if(email === "admin@gmail.com" && password === "admin123"){
        alert("Admin Login Successful");
        window.location.href = "admin-dashboard.html";
    } else {
        alert("Invalid Admin Credentials");
    }
});
</script>



</body>
</html>