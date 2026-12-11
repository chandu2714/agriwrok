<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>updatevendor | owm_web</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/updatevendor.css"/>
</head>
<body>
  <%
String GET_VENDOR_BY_ID = "select * from vendor where vendor_id=?";


String vendors_id = request.getParameter("vendor_id");
int vendor_id = Integer.parseInt(vendors_id);

int vendorid=0;
String vendor_name="";
String owner_name="";
String Email="";
String password="";
long phone_number=0;
String location="";
long price_for_member=0;
int pincode=0;
int workforce_count=0;
int rating=0;



try{
	Class.forName("oracle.jdbc.driver.OracleDriver");
	Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","project","project");
	PreparedStatement ps = con.prepareStatement(GET_VENDOR_BY_ID);
	ps.setInt(1, vendor_id);
	
	ResultSet rs = ps.executeQuery();
	
	if(rs.next()){
		vendorid = rs.getInt(1);
		vendor_name = rs.getString(2);
		owner_name = rs.getString(3);
		Email = rs.getString(4);
		password = rs.getString(5);
		phone_number = rs.getLong(6);
		location = rs.getString(7);
		price_for_member = rs.getLong(8);
		pincode = rs.getInt(9);
		workforce_count =rs. getInt(10);
		rating = rs.getInt(11);
			
	}
	
	}catch(Exception e){
		e.printStackTrace();
	}
%>
 
<!-- ================= NAVBAR ================= -->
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

            <!-- Logout -->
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
<section class="page-header text-center">
    <h2>Update Vendor</h2>
    <p class="mb-0">Search and update vendor details</p>
</section>
<!-- ================= CONTENT ================= -->
<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-lg-10">

            <div class="form-card">

                <!-- ===== FIND FARMER ===== -->
                <!-- <div class="search-box">
                    <form>
                        <div class="row align-items-end">
                            <div class="col-md-8">
                               // <label class="form-label">Enter Farmer Email</label>
                                <input type="email"  name="email" class="form-control" placeholder="farmer@email.com">
                            </div>
                            <div class="col-md-4 d-grid">
                                <button type="submit" class="btn btn-success">
                                    <i class="bi bi-search"></i> Find Farmer
                                </button>
                            </div>
                        </div>
                    </form>
                </div> -->

                <!-- ===== UPDATE FORM ===== -->
                <form action ="updatevendor_controler.jsp" method="post">
                    <div class="row g-3">
                    <div class="col-md-6">
                            <label class="form-label">vendor_id</label>
                            <input type="text" name="vendor_id" value="<%=vendor_id%>"class="form-control">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">vendor_name</label>
                            <input type="text" name="vendor_name"  value="<%=vendor_name%>"class="form-control" >
                        </div>
                    

                        <div class="col-md-6">
                            <label class="form-label">owner_name</label>
                            <input type="text" name="owner_name" value="<%=owner_name%>"class="form-control" >
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Email</label>
                            <input type="email" name="Email" value="<%=Email%>"class="form-control" placeholder="example@email.com">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Password</label>
                            <input type="password" name="password" value="<%=password%>"class="form-control" placeholder="Create password">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">phone_number</label>
                            <input type="tel" name="phone_number" value="<%=phone_number%>" class="form-control" >
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">location</label>
                            <input type="text" name="location" value="<%=location%>" class="form-control" >
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">price_for_member</label>
                            <input type="text" name="price_for_member" value="<%=price_for_member%>" class="form-control" required >
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">pincode</label>
                            <input type="text" name="pincode" value="<%=pincode%>" class="form-control" >
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">workforce_count</label>
                            <input type="text" name="workforce_count" class="form-control" value="<%=workforce_count%>">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">rating</label>
                            <input type="text" name="rating" value="<%=rating%>" class="form-control">
                        </div>

                       

                    <div class="text-center mt-4">
                        <input type="submit" value="updatevendor" class="btn btn-success me-2">
                            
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
    © 2026 AgriWork | Admin Panel
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
 
 


</body>
</html>