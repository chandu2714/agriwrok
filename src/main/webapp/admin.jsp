<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>admin | owm_web</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/admin.css"/>
</head>
<body>
<!-- ================= NAVBAR ================= -->
<nav class="navbar navbar-expand-lg navbar-dark bg-success shadow">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">🌱 AgriWork Admin</a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#adminNavbar">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="adminNavbar">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">

                <li class="nav-item">
                    <a class="nav-link active" href="#">Home</a>
                </li>
                <!-- bookings -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                        booking
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="addbooking.jsp">Add bookings</a></li>
                        <li><a class="dropdown-item" href="#">Update bookings</a></li>
                        <li><a class="dropdown-item" href="#">Delete bookings</a></li>
                        <li><a class="dropdown-item" href="#">View All bookings</a></li>
                    </ul>
                </li>
                

                <!-- Vendors -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                        Vendors
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="addvendor.jsp">Add Vendor</a></li>
                        <li><a class="dropdown-item" href="searchvendor.jsp">Update Vendor</a></li>
                        <li><a class="dropdown-item" href="deletevendor.jsp">Delete Vendor</a></li>
                        <li><a class="dropdown-item" href="viewall_vendors.jsp">View All Vendors</a></li>
                    </ul>
                </li>

                <!-- Farmers -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                        Farmers
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="addfarmer.jsp">Add Farmer</a></li>
                        <li><a class="dropdown-item" href="searchfarmer.jsp">Update Farmer</a></li>
                        <li><a class="dropdown-item" href="deletefarmer.jsp">Delete Farmer</a></li>
                        <li><a class="dropdown-item" href="viewall_farmers.jsp">View All Farmers</a></li>
                    </ul>
                </li>
            </ul>
             

            <ul class="navbar-nav">
                <li class="nav-item">
                    <a class="nav-link text-warning fw-semibold" href="login.html">
                        <i class="bi bi-box-arrow-right"></i> Logout
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- ================= HERO ================= -->
<section class="hero text-center">
    <h2>Welcome Admin 👋</h2>
    <p class="mb-0">
        Logged in as:
        <span class="admin-email">admin@agriwork.com</span>
    </p>
</section>

<!-- ================= DASHBOARD ================= -->
<div class="container mt-5">
    <div class="row g-4">

        <div class="col-md-4">
            <div class="stat-card text-center">
                <div class="stat-icon mb-2">
                    <i class="bi bi-truck"></i>
                </div>
                <div class="stat-title">Total Vendors</div>
                <div class="stat-value">45</div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card text-center">
                <div class="stat-icon mb-2">
                    <i class="bi bi-person-badge"></i>
                </div>
                <div class="stat-title">Total Farmers</div>
                <div class="stat-value">120</div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card text-center">
                <div class="stat-icon mb-2">
                    <i class="bi bi-people"></i>
                </div>
                <div class="stat-title">Total Users</div>
                <div class="stat-value">165</div>
            </div>
        </div>

    </div>

    <!-- Info Card -->
    <div class="row mt-5">
        <div class="col-lg-12">
            <div class="stat-card">
                <h5 class="text-success">System Overview</h5>
                <p class="text-muted mb-0">
                    Manage vendors and farmers efficiently using the navigation menu.
                    This admin dashboard helps control the entire Online Agricultural
                    Workforce Management System in real time.
                </p>
            </div>
        </div>
    </div>
</div>

<!-- ================= FOOTER ================= -->
<footer>
    © 2026 AgriWork | Admin Dashboard
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
