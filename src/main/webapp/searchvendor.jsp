<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>searchvendor | owm_web</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/searchvendor.css"/>
</head>
<body>
<!-- NAVBAR -->

<nav class="navbar navbar-expand-lg navbar-dark bg-success shadow">
<div class="container-fluid">

<a class="navbar-brand" href="#">🌱 AgriWork Admin</a>

<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
data-bs-target="#adminNavbar">
<span class="navbar-toggler-icon"></span>
</button>

<div class="collapse navbar-collapse" id="adminNavbar">

<ul class="navbar-nav me-auto">

<li class="nav-item">
<a class="nav-link" href="admin-dashboard.html">Home</a>
</li>

<li class="nav-item">
<a class="nav-link active" href="#">Vendors</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#">Farmers</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#">Bookings</a>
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

<!-- PAGE HEADER -->

<section class="page-header text-center">
<h2>Search Vendor</h2>
<p class="mb-0">Find vendor details using email address</p>
</section>

<!-- SEARCH VENDOR -->

<div class="container mt-5">

<div class="row justify-content-center">

<div class="col-lg-6 col-md-8">

<div class="form-card search-box">

<h4 class="text-success mb-4 text-center">
<i class="bi bi-person-badge"></i> Search Vendor
</h4>

<form action="updatevendor.jsp" method="post">

<div class="mb-3">

<label class="form-label">Enter vendor_id</label>

<input type="vendor_id" name="vendor_id" 
class="form-control"
placeholder="enter vendor_id"
required>

</div>

<div class="d-grid">

<input type="submit" value="searchvendor" class="btn btn-success">

</div>

</form>

</div>

</div>

</div>

<!-- FOOTER -->

<footer>
© 2026 AgriWork | Admin Panel
</footer>

<!-- Bootstrap JS -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>



</body>
</html>