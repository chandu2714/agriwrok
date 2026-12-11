<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>updatebooking | owm_web</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/updatebooking.css"/>
</head>
<body>
<!-- ================= NAVBAR ================= -->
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
                <li class="nav-item"><a class="nav-link" href="#">Farmer</a></li>
                <li class="nav-item"><a class="nav-link active" href="#">Bookings</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- ================= BODY ================= -->
<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-lg-6 col-md-8 col-sm-10">

            <div class="update-card text-center">
                <i class="bi bi-pencil-square update-icon"></i>
                <h3 class="mt-3 text-success">Update Booking</h3>
                <p class="text-muted mb-4">
                    Enter user email to fetch and update booking details
                </p>

                <form>
                    <div class="mb-4 text-start">
                        <label class="form-label">User Email</label>
                        <input type="email" class="form-control form-control-lg"
                               placeholder="example@email.com" required>
                    </div>

                    <button type="submit" class="btn btn-find text-white">
                        <i class="bi bi-search"></i> Find Booking
                    </button>
                </form>
            </div>

        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>



</body>
</html>