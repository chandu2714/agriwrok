<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>farmer_home</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/farmer_home.css"/>
</head>
<body>
<!-- ================= NAVBAR ================= -->
<nav class="navbar navbar-expand-lg navbar-dark shadow">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">🌾 AgriWork Farmer</a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#farmerNavbar">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="farmerNavbar">

            <ul class="navbar-nav me-auto">

                <li class="nav-item">
                    <a class="nav-link active" href="#">Home</a>
                </li>

                <!-- Profile -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                        Profile
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="view_my_profile.jsp">View Profile</a></li>
                        <li><a class="dropdown-item" href="update_my_profile.jsp">Update Profile</a></li>
                    </ul>
                </li>

                <!-- Bookings -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                        Bookings
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="viewbookings.jsp">View All Bookings</a></li>
                        <li><a class="dropdown-item" href="startbooking.jsp">Start Booking</a></li>
                    </ul>
                </li>

            </ul>

            <ul class="navbar-nav">
                <!-- Back -->
                <li class="nav-item">
                    <a class="nav-link text-info fw-semibold" href="login.jsp">
                        <i class="bi bi-arrow-left"></i> Back
                    </a>
                </li>

                <!-- Logout -->
                <li class="nav-item">
                    <a class="nav-link text-warning fw-semibold" href="logout.jsp">
                        <i class="bi bi-box-arrow-right"></i> Logout
                    </a>
                </li>
            </ul>

        </div>
    </div>
</nav>

<!-- ================= HERO ================= -->
<section class="hero text-center">
    <h2>Welcome Farmer 👨‍🌾</h2>
    <p>
        Logged in as:
        <span class="fw-bold">farmer@agriwork.com</span>
    </p>
</section>

<!-- ================= DASHBOARD ================= -->
<div class="container mt-5">
    <div class="row g-4">

        <!-- View Profile -->
        <div class="col-md-3">
            <div class="stat-card text-center">
                <div class="stat-icon">
                    <i class="bi bi-person-circle"></i>
                </div>
                <div class="stat-title">View Profile</div>
                <a href="view_my_profile.jsp" class="btn btn-success btn-sm mt-2 btn-custom">Open</a>
            </div>
        </div>

        <!-- Update Profile -->
        <div class="col-md-3">
            <div class="stat-card text-center">
                <div class="stat-icon">
                    <i class="bi bi-pencil-square"></i>
                </div>
                <div class="stat-title">Update Profile</div>
                <a href="update_my_profile.jsp" class="btn btn-success btn-sm mt-2 btn-custom">Edit</a>
            </div>
        </div>

       

        <!-- Start Booking -->
        <div class="col-md-3">
            <div class="stat-card text-center">
                <div class="stat-icon">
                    <i class="bi bi-plus-circle"></i>
                </div>
                <div class="stat-title">Start Booking</div>
                <a href="addbooking.jsp" class="btn btn-success btn-sm mt-2 btn-custom">Start</a>
            </div>
        </div>

    </div>
    <!-- view vendors -->
        <div class="col-md-3">
            <div class="stat-card text-center">
                <div class="stat-icon">
                    <i class="bi bi-plus-circle"></i>
                </div>
                <div class="stat-title">view vendors</div>
                <a href="view_vendor_profile_farmer.jsp" class="btn btn-success btn-sm mt-2 btn-custom">Start</a>
            </div>
        </div>

    </div>
    

    <!-- Info -->
    <div class="row mt-5">
        <div class="col-lg-12">
            <div class="stat-card">
                <h5 class="text-success">Farmer Dashboard</h5>
                <p class="text-muted mb-0">
                    Manage your profile and bookings easily. You can start new bookings,
                    view existing ones, and update your details anytime using this dashboard.
                </p>
            </div>
        </div>
    </div>

</div>

<!-- ================= FOOTER ================= -->
<footer>
    © 2026 AgriWork | Farmer Dashboard
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>


</body>
</html>
