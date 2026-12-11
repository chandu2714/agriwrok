<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>addbooking | owm_web</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/addbooking.css"/>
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
                <li class="nav-item"><a class="nav-link" href="#">Vendor</a></li>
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
        <div class="col-lg-8 col-md-10">

            <div class="booking-card">
                <h3 class="text-center mb-4 text-success">New Booking</h3>

                <form action="add_bookings_controler.jsp">
                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label">farmer_name</label>
                            <input type="text" name="farmer_name"class="form-control">
                        </div>

                        

                        <div class="col-md-6">
                            <label class="form-label">vendor_name</label>
                            <input type="text" name="vendor_name" class="form-control">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">booking_date</label>
                            <input type="booking_date" name="booking_date" class="form-control" >
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">working_date</label>
                            <input type="working_date" name="working_date"class="form-control" >
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">number_of_workers</label>
                            <input type="text" name="number_of_workers"class="form-control">
                        </div>

                        
                        <div class="col-md-6">
                            <label class="form-label">status</label>
                            <select class="form-select" name="status">
                                <option selected disabled>Choose method</option>
                                <option>pending</option>
                                <option>complete</option>
                                <option>accepted</option>
                                <option>rejected</option>
                            </select>
                        </div>
                        
                        <div class="col-md-6">
                            <label class="form-label">payment_type</label>
                            <select class="form-select" name="payment_type">
                                <option selected disabled>Choose method</option>
                                <option>pre payment</option>
                                <option>post payment</option>
                            </select>
                        </div>

                        

                        <div class="col-md-6">
                            <label class="form-label">total_amount</label>
                            <input type="total_amount" name="total_amount" class="form-control">
                        </div>

                        <div class="col-md-12">
                            <label class="form-label">payment_details</label>
                            <input type="text" name="payment_details"class="form-control" placeholder="payment_details">
                        </div>
                        <div class="col-md-12">
                            <label class="form-label">account_number</label>
                            <input type="text" name="account_number"class="form-control" placeholder="account_number">
                        </div>
                        <div class="col-md-12">
                            <label class="form-label">account_holder_name</label>
                            <input type="text" name="account_holder_name"class="form-control" placeholder="account_holder_name">
                        </div>
                        <div class="col-md-12">
                            <label class="form-label">bank_name</label>
                            <input type="text" name="bank_name"class="form-control" placeholder="bank_name">
                        </div>
                        <div class="col-md-12">
                            <label class="form-label">ifsc_code</label>
                            <input type="text" name="ifsc_code"class="form-control" placeholder="ifsc_code">
                        </div>

                        <!-- Buttons -->
                        <div class="col-12 text-center mt-4">
                            <input type="submit" value="addbookings" class="btn btn-success px-4 me-2">
                                
                            <button type="reset" class="btn btn-secondary px-4">
                                <i class="bi bi-x-circle"></i> Clear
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