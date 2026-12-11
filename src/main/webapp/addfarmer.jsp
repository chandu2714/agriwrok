<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>addfarmer | own_web</title>
 <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/addfarmer.css"/>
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
    <h2>Add New Farmer</h2>
    <p class="mb-0">Register farmer details into the system</p>
</section>

<!-- ================= FORM ================= -->
<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-lg-10">

            <div class="form-card">
                <form  action="addfarmer_controler.jsp">back

                    <div class="row g-3">
                    
                    
                        <div class="col-md-6">
                            <label class="form-label">First Name</label>
                            <input type="text" name="farmer_name" class=" form-control" placeholder="Enter first name">
                        </div>

                       

                        <div class="col-md-6">
                            <label class="form-label">Email</label>
                            <input type="email"  name="Email"class="form-control" placeholder="example@email.com">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Password</label>
                            <input type="password"name="password" class="form-control" placeholder="Create password">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Mobile Number</label>
                            <input type="tel" name="phone_number" class="form-control" placeholder="Enter mobile number">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Aadhaar Number</label>
                            <input type="text" name="adhar_number" class="form-control" placeholder="Enter Aadhaar number">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Crop Type</label>
                            <input type="text" class="form-control" placeholder="e.g. Rice, Wheat, Cotton">
                        </div>

                        <div class="col-md-12">
                            <label class="form-label">Address</label>
                            <textarea class="form-control" rows="3" placeholder="Enter address"></textarea>
                        </div>
                    </div>

                    <div class="text-center mt-4">
                        <input type="submit"  value="addfarmer"class="btn btn-success me-2">
                            
                        <button type="reset" class="btn btn-outline-secondary">
                            Clear
                        </button>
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