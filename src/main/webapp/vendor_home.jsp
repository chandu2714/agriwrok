<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>vendor_home</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/vendor_home.css"/>
</head>
<body>
<!-- ================= NAVBAR ================= -->
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">🚜 Vendor Panel</a>

        <button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#nav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="nav">

            <ul class="navbar-nav me-auto">

                <!-- Profile -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown">
                        Profile
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="view_vendor_profile.jsp">View Profile</a></li>
                        <li><a class="dropdown-item" href="update_vendor_profile.jsp">Update Profile</a></li>
                    </ul>
                </li>

                <!-- Requests -->
                <li class="nav-item">
                    <a class="nav-link" href="view_requests.jsp">View Requests</a>
                </li>

            </ul>

            <ul class="navbar-nav">
                <li class="nav-item">
                    <a class="nav-link text-warning" href="logout.jsp">
                        <i class="bi bi-box-arrow-right"></i> Logout
                    </a>
                </li>
            </ul>

        </div>
    </div>
</nav>

<!-- ================= HERO ================= -->
<section class="hero text-center">
    <h2>Welcome Vendor 👋</h2>
    <p>Manage your profile and handle farmer requests easily</p>
</section>

<!-- ================= DASHBOARD ================= -->
<div class="container mt-5">
    <div class="row g-4">

        <!-- View Profile -->
        <div class="col-md-4">
            <div class="card-box">
                <div class="icon mb-2">
                    <i class="bi bi-person-circle"></i>
                </div>
                <h5>View Profile</h5>
                <p class="text-muted">Check your personal details</p>
                <a href="view_vendor_profile.jsp" class="btn btn-success btn-sm">Open</a>
            </div>
        </div>

        <!-- Update Profile -->
        <div class="col-md-4">
            <div class="card-box">
                <div class="icon mb-2">
                    <i class="bi bi-pencil-square"></i>
                </div>
                <h5>Update Profile</h5>
                <p class="text-muted">Edit your information</p>
                <a href="update_vendor_profile.jsp" class="btn btn-warning btn-sm">Update</a>
            </div>
        </div>

        <!-- View Requests -->
        <div class="col-md-4">
            <div class="card-box">
                <div class="icon mb-2">
                    <i class="bi bi-list-check"></i>
                </div>
                <h5>Farmer Requests</h5>
                <p class="text-muted">View incoming booking requests</p>
                <a href="view_requests.jsp" class="btn btn-primary btn-sm">View</a>
            </div>
        </div>

    </div>

    <!-- Info -->
    <div class="row mt-5">
        <div class="col-lg-12">
            <div class="card-box">
                <h5 class="text-success">Vendor Dashboard</h5>
                <p class="text-muted">
                    This panel allows vendors to manage their profile and respond to farmer booking requests.
                    Stay updated and provide services efficiently.
                </p>
            </div>
        </div>
    </div>

</div>

<!-- ================= FOOTER ================= -->
<footer>
    © 2026 AgriWork | Vendor Dashboard
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>


</body>
</html>