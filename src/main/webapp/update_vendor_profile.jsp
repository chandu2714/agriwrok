
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Edit Vendor Profile</title>

<style>
body {
    font-family: 'Segoe UI';
    background: linear-gradient(to right, #11998e, #38ef7d);
}

.container {
    width: 45%;
    margin: 50px auto;
    background: white;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0px 0px 15px gray;
}

h2 {
    text-align: center;
    color: #00796b;
}

label {
    font-weight: bold;
}

input {
    width: 100%;
    padding: 10px;
    margin: 8px 0 15px 0;
    border-radius: 5px;
    border: 1px solid #ccc;
}

button {
    width: 100%;
    padding: 12px;
    background: #00796b;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}

button:hover {
    background: #004d40;
}
</style>

</head>
<body>

<div class="container">

<%
Integer vendor_id = (Integer) session.getAttribute("loggedInvendor_id");

if(vendor_id == null){
    out.println("<h3 style='color:red;'>Please login first!</h3>");
    return;
}

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");
    con = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE","project","project");

    ps = con.prepareStatement("SELECT * FROM vendor WHERE vendor_id=?");
    ps.setInt(1, vendor_id);
    rs = ps.executeQuery();

    if(rs.next()){
%>

<h2>✏ Edit Vendor Profile</h2>

<form action="update_vendor_profile_controler.jsp" method="post">

<label>Vendor Name</label>
<input type="text" name="vendor_name" value="<%=rs.getString("vendor_name")%>" required>

<label>Owner Name</label>
<input type="text" name="owner_name" value="<%=rs.getString("owner_name")%>" required>

<label>Email</label>
<input type="email" name="email" value="<%=rs.getString("Email")%>" required>

<label>Password</label>
<input type="password" name="password" value="<%=rs.getString("password")%>" required>

<label>Phone</label>
<input type="text" name="phone" value="<%=rs.getLong("phone_number")%>" required>

<label>Location</label>
<input type="text" name="location" value="<%=rs.getString("location")%>" required>

<label>Price Per Member</label>
<input type="text" name="price" value="<%=rs.getLong("price_for_member")%>" required>

<label>Pincode</label>
<input type="text" name="pincode" value="<%=rs.getString("pincode")%>" required>

<label>Workforce Count</label>
<input type="text" name="workforce" value="<%=rs.getString("workforce_count")%>" required>

<label>Rating</label>
<input type="text" name="rating" value="<%=rs.getString("rating")%>" required>

<button type="submit">Update Profile</button>

</form>

<%
    }
}catch(Exception e){
    out.println(e);
}
%>

</div>
</body>
</html>

