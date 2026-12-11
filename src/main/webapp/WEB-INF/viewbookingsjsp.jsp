<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>View Bookings</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #eef2f7;
    margin: 0;
}

/* Header */
.header {
    background: #3498db;
    color: white;
    padding: 15px;
    text-align: center;
}

/* Container */
.container {
    width: 90%;
    margin: 20px auto;
}

/* Booking Card */
.booking-card {
    background: #fff;
    border-radius: 12px;
    padding: 20px;
    margin-bottom: 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 3px 10px rgba(0,0,0,0.1);
    transition: 0.3s;
}

.booking-card:hover {
    transform: scale(1.01);
}

/* Left Section */
.left {
    flex: 3;
}

.booking-title {
    font-size: 22px;
    font-weight: bold;
    color: #2c3e50;
}

.booking-info {
    margin-top: 8px;
    color: #555;
    line-height: 1.6;
}

/* Right Section */
.right {
    flex: 1;
    text-align: right;
}

.status {
    font-size: 18px;
    font-weight: bold;
    margin-bottom: 10px;
}

.status.pending { color: orange; }
.status.confirmed { color: green; }
.status.cancelled { color: red; }

.btn {
    padding: 8px 15px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    margin-top: 5px;
}

.btn-cancel {
    background: #e74c3c;
    color: white;
}

.btn-update {
    background: #2ecc71;
    color: white;
}

/* Mobile */
@media (max-width: 768px) {
    .booking-card {
        flex-direction: column;
        text-align: left;
    }
    .right {
        text-align: left;
        margin-top: 10px;
    }
}
</style>

</head>

<body>

<div class="header">
    <h2>📋 Booking Details</h2>
</div>

<div class="container">

<%
String GET_ALL_BOOKINGS = "SELECT * FROM bookings";

Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    Class.forName("oracle.jdbc.driver.OracleDriver");

    conn = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE","project","project");

    ps = conn.prepareStatement(GET_ALL_BOOKINGS);
    rs = ps.executeQuery();

    while(rs.next()){
        String status = rs.getString("status");
%>

<div class="booking-card">

    <!-- LEFT -->
    <div class="left">
        <div class="booking-title">
            📌 Booking ID: <%=rs.getInt("booking_id")%>
        </div>

        <div class="booking-info">
            <b>Farmer Name:</b> <%=rs.getString("farmer_name")%> <br>
            <b>Vendor Name:</b> <%=rs.getString("vendor_name")%> <br>
            <b>Service:</b> <%=rs.getString("service")%> <br>
            <b>Date:</b> <%=rs.getDate("booking_date")%> <br>
            <b>Location:</b> <%=rs.getString("location")%> <br>
        </div>
    </div>

    <!-- RIGHT -->
    <div class="right">

        <div class="status <%=status.toLowerCase()%>">
            <%=status%>
        </div>

        <!-- Update Button -->
        <form action="updateBooking.jsp" method="post">
            <input type="hidden" name="bookingId" value="<%=rs.getInt("booking_id")%>">
            <button type="submit" class="btn btn-update">Update</button>
        </form>

        <!-- Cancel Button -->
        <form action="deleteBooking.jsp" method="post">
            <input type="hidden" name="bookingId" value="<%=rs.getInt("booking_id")%>">
            <button type="submit" class="btn btn-cancel">Cancel</button>
        </form>

    </div>

</div>

<%
    }

} catch(Exception e){
%>

<p style="color:red; text-align:center;">
    ❌ Error loading booking data
</p>

<%
e.printStackTrace();
} finally {
    if(rs != null) rs.close();
    if(ps != null) ps.close();
    if(conn != null) conn.close();
}
%>

</div>

</body>
</html>


</body>
</html>