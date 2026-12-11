<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>registration | owm_web</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

</head>
<body>
<nav class="navbar navbar-dark bg-success">
    <div class="container">
        <span class="navbar-brand fw-bold">🌱 AgriWork</span>
    </div>
</nav>

<div class="container py-5">
    <div class="col-md-8 mx-auto">
        <div class="card p-4">

            <h3 class="text-center mb-4">Register</h3>

            <!-- Role Selection -->
            <div class="mb-3">
                <label>Select Registration Type</label>
                <select class="form-select" id="roleSelect">
                    <option value="">-- Select --</option>
                    <option value="farmer">Register as Farmer</option>
                    <option value="vendor">Register as Vendor</option>
                </select>
            </div>

            <!-- Registration Form -->
            <form  action="registration_farmer_controler.jsp" id="farmerRegisterForm" style="display:none;">

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <input type="text" name="Full name" class="form-control" placeholder="Full Name" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <input type="tel" name="phone Number" class="form-control" placeholder="Phone Number" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <input type="email" name="Email" class="form-control" placeholder="Email" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <input type="text" name="Aadhar Number" class="form-control" placeholder="Aadhar Number" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <input type="password" name="Password" class="form-control" placeholder="Password" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <input type="password" name="Confirm Password" class="form-control" placeholder="Confirm Password" required>
                    </div>
                </div>

                <div class="mb-3">
                    <textarea class="form-control" placeholder="Address" rows="3" required></textarea>
                </div>

                <button class="btn btn-success w-100">submit</button>
            </form>
            <form id="vendorRegisterForm" style="display:none;">
            <h1>vendor</h1>
                            <div class="row">
                    <div class="col-md-6 mb-3">
                        <input type="text" name="Full Name" class="form-control" placeholder="Full Name" required>
                    </div>
                    

                    <div class="col-md-6 mb-3">
                        <input type="text" name="Phona Number" class="form-control" placeholder="Phone Number" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <input type="email" name="Email" class="form-control" placeholder="Email" required>
                    </div>

                    

                    <div class="col-md-6 mb-3">
                        <input type="password" name="Password" class="form-control" placeholder="Password" required>
                    </div>

                <div class="mb-3">
                    <textarea class="form-control" placeholder="location" rows="3" required></textarea>
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <input type="number" name="pincode" class="form-control" placeholder="pincode" required>
                    </div>
                    <div class="row">
                    <div class="col-md-6 mb-3">
                        <input type="text" number="Work force count" class="form-control" placeholder="work force count" required>
                    </div>
                    <div class="row">
                    <div class="col-md-6 mb-3">
                        <input type="text" name="rating" class="form-control" placeholder="rating" required>
                    </div>

                <button class="btn btn-success w-100">submit</button>
            </form>

            <div id="successMsg" class="alert alert-success mt-3 text-center" style="display:none;">
                ✅ Registration Successful!
            </div>

        </div>
    </div>
</div>

<script>
document.getElementById("roleSelect").addEventListener("change", function () {
	const val=document.getElementById("roleSelect").value;
	console.log(val);
	const farmerForm = document.getElementById("farmerRegisterForm");
	const vendorForm = document.getElementById("vendorRegisterForm");
    if ( val=='farmer') {
    	console.log("success")
    	 farmerForm.style.display = "block";
    	 vendorForm.style.display = "none";
    } else {
    	farmerForm.style.display = "none";
   	 vendorForm.style.display = "block";
    }
});

document.getElementById("registerForm").addEventListener("submit", function (e) {
    e.preventDefault();

    // simple validation
    const password = this.querySelectorAll("input[type=password]")[0].value;
    const confirm = this.querySelectorAll("input[type=password]")[1].value;

    if (password !== confirm) {
        alert("Passwords do not match!");
        return;
    }

    document.getElementById("successMsg").style.display = "block";
    this.reset();
});
</script>

</body>
</html>