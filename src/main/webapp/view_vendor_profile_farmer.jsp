<!DOCTYPE html>

<html>
<head>
<meta charset="ISO-8859-1">
<title>View Vendors</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #eef2f7;
    margin: 0;
}

/* Header */
.header {
    background: #1abc9c;
    color: white;
    padding: 15px;
    text-align: center;
}

/* Container */
.container {
    width: 90%;
    margin: 20px auto;
}

/* Card Layout (Vertical) */
.vendor-card {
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

.vendor-card:hover {
    transform: scale(1.01);
}

/* Left Section */
.left {
    flex: 3;
}

.vendor-title {
    font-size: 22px;
    font-weight: bold;
    color: #2c3e50;
}

.vendor-info {
    margin-top: 8px;
    color: #555;
    line-height: 1.6;
}

/* Right Section */
.right {
    flex: 1;
    text-align: right;
}

.price {
    font-size: 20px;
    color: green;
    font-weight: bold;
}

.rating {
    margin-top: 10px;
    font-size: 18px;
    color: orange;
    font-weight: bold;
}

/* Mobile responsive */
@media (max-width: 768px) {
    .vendor-card {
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
    <h2>🚜 Vendor Details</h2>
</div>

<div class="container">

<%@ page import="java.sql.*" %>

<%
String GET_ALL_VENDORS = "select * from vendor";

Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
Class.forName("oracle.jdbc.driver.OracleDriver");
conn = DriverManager.getConnection(
"jdbc:oracle:thin:@localhost:1521:XE","project","project");


ps = conn.prepareStatement(GET_ALL_VENDORS);
rs = ps.executeQuery();

while(rs.next()){


%>

```
<div class="vendor-card">

    <!-- LEFT -->
    <div class="left">
        <div class="vendor-title">
            🚜 <%=rs.getString(2)%>
        </div>

        <div class="vendor-info">
        <b>id:</b> <%=rs.getString(1)%> <br>
        <b>vendor:</b> <%=rs.getString(2)%> <br>
             <b>Owner:</b> <%=rs.getString(3)%> <br>
             <b>Email:</b> <%=rs.getString(4)%> <br>
             <b>Phone:</b> <%=rs.getLong(6)%> <br>
             <b>Location:</b> <%=rs.getString(7)%> <br>
            <b>price_for_member:</b> <%=rs.getString(8)%> <br>
             <b>Pincode:</b> <%=rs.getInt(9)%> <br>
             <b>Workers:</b> <%=rs.getInt(10)%><br>
            <b>rating:</b> <%=rs.getString(11)%> <br>
           
        </div>
  
    </div>

   <div class="right">
    <form action="book_Vendor.jsp" method="post">
        <input type="hidden" name="vendorId" value="<%=rs.getString(1)%>">
        <button type="submit" class="btn btn-primary w-100">
            Book Vendor
        </button>
    </form>
</div>

        
    </div>

</div>
```

<%
}

} catch(Exception e){
%>

<p style="color:red; text-align:center;">
    ❌ Error loading vendor data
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
