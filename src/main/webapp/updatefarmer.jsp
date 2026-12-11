<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>updatefarmer | owm_web</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/updatefarmer.css"/>
</head>
<body>
<%
 String GET_FARMER_BY_ID = "select * from farmer where farmer_id =?";


String farmers_id = request.getParameter("farmer_id");
int farmerid=0;
int farmer_id = Integer.parseInt(farmers_id);


String farmer_name="";
String Email="";
String password="";
long phone_number=0;
String address="";
long adhar_number=0;


try{
	Class.forName("oracle.jdbc.driver.OracleDriver");
	Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","project","project");
	PreparedStatement ps = conn.prepareStatement(GET_FARMER_BY_ID );
	ps.setInt(1, farmer_id);
	
	 ResultSet rs = ps.executeQuery();
	
	if(rs.next()) {
		farmerid = rs.getInt(1);
		farmer_name = rs.getString(2);
		Email = rs.getString(3);
		password = rs.getString(4);
		phone_number = rs.getLong(5);
		address = rs.getString(6);
		adhar_number = rs.getLong(7);
		
		}
}catch(Exception e){
	e.printStackTrace();
	
	
}

%>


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
    <h2>Update Farmer</h2>
    <p class="mb-0">Find farmer by email and update details</p>
</section>

<!-- ================= CONTENT ================= -->
<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-lg-10">

            <div class="form-card">

                <!-- ===== FIND FARMER ===== -->
                <!-- <div class="search-box">
                    <form >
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
                <form action = "updatefarmer_controler.jsp" method="post">
                    <div class="row g-3">
                    <div class="col-md-6">
                            <label class="form-label">farmer_id</label>
                            <input type="text"  name="farmer_id" value="<%=farmerid%>" class="form-control">
                        </div>
                    

                        <div class="col-md-6">
                            <label class="form-label">farmer_name</label>
                            <input type="text"  name="farmer_name" value="<%=farmer_name%>"class="form-control">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Email</label>
                            <input type="email"  name="Email" value="<%=Email%>"class="form-control" placeholder="example@email.com">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Password</label>
                            <input type="password"name="password"  value="<%=password%>"class="form-control" placeholder="Create password">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">phone_number</label>
                            <input type="tel"  name="phone_number" value="<%=phone_number%>"class="form-control">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">adhar_number</label>
                            <input type="text"  name="adhar_number" value="<%=adhar_number%>"class="form-control" >
                        </div>

                        

                        <div class="col-md-12">
                            <label class="form-label">Address</label>
                            <input type="text" name="address" value="<%=address%>"class="form-control">
                        </div>
                    </div>

                    <div class="text-center mt-4">
                        <input type="submit" value="updatefarmer" class="btn btn-success me-2">
                            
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