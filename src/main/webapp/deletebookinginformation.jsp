<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>deletebookinginformation | owm_web</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/deletebookinginformation.css"/>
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
                <li class="nav-item"><a class="nav-link" href="#">Farmers</a></li>
                <li class="nav-item"><a class="nav-link active" href="#">Bookings</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- ================= BODY ================= -->
<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-lg-10 col-md-11">

            <div class="delete-booking-card">
                <h3 class="text-center mb-4 page-title">
                    <i class="bi bi-trash3-fill"></i> Delete Booking
                </h3>

                <form>
                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label">First Name</label>
                            <input type="text" class="form-control" readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Last Name</label>
                            <input type="text" class="form-control" readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">User Email</label>
                            <input type="email" class="form-control" readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Password</label>
                            <input type="password" class="form-control" readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Number of Workers</label>
                            <input type="number" class="form-control" readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Payment Type</label>
                            <select class="form-select" disabled>
                                <option>Online</option>
                                <option>Offline</option>
                            </select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Location</label>
                            <input type="text" class="form-control" readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Date</label>
                            <input type="date" class="form-control" readonly>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Time</label>
                            <input type="time" class="form-control" readonly>
                        </div>

                        <!-- Buttons -->
                        <div class="col-12 text-center mt-4">
                            <button type="submit" class="btn btn-delete text-white me-3">
                                <i class="bi bi-trash"></i> Delete
                            </button>
                            <button type="button" class="btn btn-secondary btn-cancel">
                                <i class="bi bi-x-circle"></i> Cancel
                            </button>
                        </div>

                    </div>
                </form>

            </div>

        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>



</body>
</html>