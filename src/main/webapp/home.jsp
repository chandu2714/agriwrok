<%@ page language="java" contentType="text/html; UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>home | owm_web</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/home.css"/>
</head>
<body>
<!-- ================= NAVBAR ================= -->
<nav class="navbar navbar-expand-lg navbar-dark bg-success fixed-top">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">
            🌱 AgriWork
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#navbarMenu">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarMenu">
            <ul class="navbar-nav ms-auto"> 
                <li class="nav-item"><a class="nav-link active" href="#">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Contact Us</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Help</a></li>
                <li class="nav-item">
                    <a class="btn btn-light btn-sm ms-lg-3" href="login.jsp">Login</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- ================= HERO ================= -->
<section class="hero-section text-center">
    <div class="container">
        <h1>Online Agricultural Workforce Management System</h1>
        <p class="lead mt-3">
            A digital platform connecting farmers with skilled agricultural workers
        </p>
        <a href="#" class="btn btn-warning btn-lg mt-4">Explore Platform</a>
    </div>
</section>

<!-- ================= CONTENT ================= -->
<section class="section-padding">
    <div class="container">
        <div class="row align-items-center mb-5">
            <div class="col-md-6">
                <h2 class="text-success fw-bold">About the System</h2>
                <p class="mt-3">
                    The Online Agricultural Workforce Management System is designed to
                    simplify labor management in agriculture. It helps farmers find
                    available workers quickly and manage tasks efficiently.
                </p>
                <p>
                    Workers can register, view job opportunities, and receive fair wages,
                    while farmers can plan seasonal activities without labor shortages.
                </p>
            </div>
            <div class="col-md-6">
                <img src="https://images.unsplash.com/photo-1592982537447-6b1a7b0c5c09"
                     class="img-fluid rounded shadow" alt="Agricultural Workers">
            </div>
        </div>

        <div class="row align-items-center">
            <div class="col-md-6 order-md-2">
                <h2 class="text-success fw-bold">Key Benefits</h2>
                <ul class="mt-3">
                    <li>Efficient workforce allocation</li>
                    <li>Reduced dependency on middlemen</li>
                    <li>Better income opportunities for workers</li>
                    <li>Improved agricultural productivity</li>
                </ul>
            </div>
            <div class="col-md-6 order-md-1">
                <img src="https://images.unsplash.com/photo-1625246333195-78d9c38ad449"
                     class="img-fluid rounded shadow" alt="Farming Field">
            </div>
        </div>
    </div>
</section>

<!-- ================= FOOTER ================= -->
<footer class="pt-4">
    <div class="container">
        <div class="row">
            <div class="col-md-6">
                <h5>🌱 AgriWork</h5>
                <p>
                    Empowering farmers and agricultural workers through technology.
                </p>
            </div>

            <div class="col-md-3">
                <h6>Quick Links</h6>
                <ul class="list-unstyled">
                    <li><a href="#">Home</a></li>
                    <li><a href="#">Contact Us</a></li>
                    <li><a href="#">Help</a></li>
                </ul>
            </div>

            <div class="col-md-3">
                <h6>Support</h6>
                <p>Email: support@agriwork.com<br>
                   Phone: +91 90000 00000</p>
            </div>
        </div>

        <hr class="border-light">
        <p class="text-center mb-0">
            © 2026 AgriWork. All Rights Reserved.
        </p>
    </div>
</footer>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>