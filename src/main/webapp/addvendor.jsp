<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>addvendor | owm_web</title>
 <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/addvendor.css"/>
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
                <li class="nav-item"><a class="nav-link active" href="#">Vendors</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Farmers</a></li>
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
    <h2>Add New Vendor</h2>
    <p class="mb-0">Register vendor details into the system</p>
</section>

<!-- ================= FORM ================= -->
<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-lg-10">

            <div class="form-card">
                <form  action="addvendor_controler.jsp">

                    <div class="row g-3">
                    
                        <div class="col-md-6">
                            <label class="form-label">vendor Name</label>
                            <input type="text"  name="vendor_name" class="form-control" placeholder="Enter vendor name">
                        </div>
                            <div class="col-md-6">
                            <label class="form-label">owner Name</label>
                            <input type="text"  name="owner Name" class="form-control" placeholder="Enter owner Name ">
                        </div>
                            
                       

                        <div class="col-md-6">
                            <label class="form-label">Vendor Email</label>
                            <input type="email" name="Email" class="form-control" placeholder="example@email.com">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Password</label>
                            <input type="password" name="password"class="form-control" placeholder="Create password">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Mobile Number</label>
                            <input type="tel" name="phone_number" class="form-control" placeholder="Enter mobile number">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Company Name</label>
                            <input type="text"  name="companyname" class="form-control" placeholder="Company / Business name">
                        </div>
                         <div class="col-md-6">
                            <label class="form-label">rating</label>
                            <input type="text"  name="rating" class="form-control" placeholder="rating">
                        </div>
                        

                        <div class="col-md-6">
                            <label class="form-label">workforce_count</label>
                            <input type="number" name="workforce_count" class="form-control" placeholder="e.g. 25">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Payment Method</label>
                            <select class="form-select">
                                <option selected disabled>Choose method</option>
                                <option>Online</option>
                                <option>Offline</option>
                            </select>
                        </div>
                        <div class="col-md-12">
                            <label class="form-label">priceformember</label>
                            <input type="text" name="pricefor_member" class="form-control" name rows="2" placeholder="Enter priceformember ">
                        </div>

                        <div class="col-md-12">
                            <label class="form-label">location</label>
                            <input type="text" name="location" class="form-control" name rows="2" placeholder="Enter location">
                        </div> 
                         <div class="col-md-6">
                            <label class="form-label">pincode</label>
                            <input type="text"  name="pincode" class="form-control" placeholder="pincode">
                        </div>

                        <div class="col-md-12">
                            <label class="form-label">Services Provided</label>
                            <input type="text" name="services provided"  class="form-control" rows="3" placeholder="Describe vendor services"></textarea>
                        </div>
                    </div>

                    <div class="text-center mt-4">
                        <input type="submit" value="addvendor" class="btn btn-success me-2">
                            
                        <button type="reset" class="btn btn-outline-secondary">
                            Reset
                        </button>
                    </div>

                </form>
            </div>

        </div>
    </div>
</div>

<!-- ================= FOOTER ================= -->
<footer>
    © 2026 AgriWork | Vendor Management
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>


</body>
</html>