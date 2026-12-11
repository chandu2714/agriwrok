<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>searchbookinginformation | owm_web</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/searchbookinginformation.css"/>
</head>
<body>
<!-- NAVBAR -->

<nav class="navbar navbar-expand-lg">
<div class="container-fluid">

<a class="navbar-brand" href="#">AgriWork</a>

<button class="navbar-toggler bg-light" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
<span class="navbar-toggler-icon"></span>
</button>

<div class="collapse navbar-collapse" id="navbarNav">

<ul class="navbar-nav ms-auto">

<li class="nav-item"><a class="nav-link" href="#">Home</a></li>
<li class="nav-item"><a class="nav-link" href="#">Vendors</a></li>
<li class="nav-item"><a class="nav-link" href="#">Farmers</a></li>
<li class="nav-item"><a class="nav-link active" href="#">Bookings</a></li>
<li class="nav-item"><a class="nav-link" href="#">Logout</a></li>

</ul>

</div>
</div>
</nav>

<!-- SEARCH SECTION -->

<div class="container my-5">

<div class="row justify-content-center">

<div class="col-lg-6 col-md-8 col-sm-10">

<div class="search-card text-center">

<i class="bi bi-search search-icon"></i>

<h3 class="mt-3 mb-4 page-title">Search Booking</h3>

<form>

<div class="mb-4 text-start">
<label class="form-label">Farmer Email</label>
<input type="email" class="form-control form-control-lg"
placeholder="farmer@email.com" required>
</div>

<button type="submit" class="btn btn-search text-white">
<i class="bi bi-search"></i> Find Booking
</button>

</form>

</div>

</div>
</div>


<!-- BOOKING DETAILS SECTION -->

<div class="row justify-content-center">

<div class="col-lg-10">

<div class="details-card">

<h4 class="page-title mb-4">
<i class="bi bi-card-list"></i> Booking Details
</h4>

<div class="table-responsive">

<table class="table table-bordered table-hover">

<thead class="table-success">

<tr>
<th>Name</th>
<th>Email</th>
<th>Phone Number</th>
<th>Address</th>
<th>Crop Type</th>
<th>Date</th>
<th>Time</th>
<th>Payment Details</th>
</tr>

</thead>

<tbody>

<tr>
<td>Ramesh</td>
<td>ramesh@gmail.com</td>
<td>9876543210</td>
<td>Guntur</td>
<td>Rice</td>
<td>20-03-2026</td>
<td>08:00 AM</td>
<td>Paid (UPI)</td>
</tr>

</tbody>

</table>

</div>

</div>

</div>

</div>

</div>


<!-- Bootstrap JS -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>



</body>
</html>