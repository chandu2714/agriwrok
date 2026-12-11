<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>searchfarmerinformation | owm_web</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/searchfarmerinformation.css"/>
</head>
<body>
<!-- ================= NAVBAR ================= -->
<nav class="navbar navbar-expand-lg navbar-dark bg-success shadow">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">🌱 AgriWork Admin</a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNavbar">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="adminNavbar">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link" href="#">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Vendors</a></li>
                <li class="nav-item"><a class="nav-link active" href="#">Farmers</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Bookings</a></li>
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

<!-- ================= PAGE HEADER ================= -->
<section class="page-header">
    <h2>Search Farmer</h2>
    <p class="mb-0">View farmer details</p>
</section>

<!-- ================= FARMER DETAILS ================= -->
<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-lg-10">

            <div class="details-card">
                <form>
                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label">First Name</label>
                            <input type="text" class="form-control" value="Ramesh" readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Last Name</label>
                            <input type="text" class="form-control" value="Kumar" readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Farmer Email</label>
                            <input type="email" class="form-control" value="ramesh@gmail.com" readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Password</label>
                            <input type="password" class="form-control" value="password123" readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Gender</label>
                            <input type="text" class="form-control" value="Male" readonly>
                        </div>

                        <div class="col-md-12">
                            <label class="form-label">Address</label>
                            <textarea class="form-control" rows="3" readonly>
Village, Mandal, District, State
                            </textarea>
                        </div>

                    </div>

                    <div class="text-center mt-4">
                        <a href="search-farmer.html" class="btn btn-secondary">
                            <i class="bi bi-arrow-left"></i> Back
                        </a>
                    </div>

                </form>
            </div>

        </div>
    </div>
</div>

<!-- ================= FOOTER ================= -->
<footer>
    © 2026 AgriWork | Farmer Management
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>


</body>
</html>