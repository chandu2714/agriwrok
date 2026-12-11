<%-- <%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@page import="java.sql.*"%> --%>
<%-- <%
Integer farmer_id = (Integer) session.getAttribute("loggedInfarmer_id");

if(farmer_id == null){
    out.println("<h3>Please login first!</h3>");
    return;
}

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");
    con = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE","project","project");

    ps = con.prepareStatement("SELECT * FROM farmer WHERE farmer_id=?");
    ps.setInt(1, farmer_id);
    rs = ps.executeQuery();

    if(rs.next()){
%>

<h2>Edit Profile</h2>

<form action="update_profile_controler.jsp" method="post">
    Name: <input type="text" name="name" value="<%=rs.getString("farmer_name")%>" /><br><br>
    
    Email: <input type="email" name="email" value="<%=rs.getString("email")%>" /><br><br>
    
    Password: <input type="text" name="password" value="<%=rs.getString("password")%>" /><br><br>
    
    Phone: <input type="text" name="phone" value="<%=rs.getLong("phone_number")%>" /><br><br>
    
    Address: <input type="text" name="address" value="<%=rs.getString("address")%>" /><br><br>
    
    Aadhar: <input type="text" name="aadhar" value="<%=rs.getLong("adhar_number")%>" /><br><br>

    <input type="submit" value="Update Profile" />
</form>

<%
    }
}catch(Exception e){
    out.println(e);
}
%>
 --%>
 <%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Edit Profile</title>

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(to right, #56ab2f, #a8e063);
    margin: 0;
    padding: 0;
}

.container {
    width: 40%;
    margin: 60px auto;
    background: #fff;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
}

h2 {
    text-align: center;
    color: #2e7d32;
    margin-bottom: 20px;
}

label {
    font-weight: bold;
    color: #333;
}

input {
    width: 100%;
    padding: 10px;
    margin-top: 5px;
    margin-bottom: 15px;
    border-radius: 6px;
    border: 1px solid #ccc;
    transition: 0.3s;
}

input:focus {
    border-color: #4CAF50;
    outline: none;
    box-shadow: 0 0 5px #4CAF50;
}

button {
    width: 100%;
    padding: 12px;
    background: #2e7d32;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #1b5e20;
}

.back {
    display: block;
    text-align: center;
    margin-top: 15px;
    text-decoration: none;
    color: #555;
}

.back:hover {
    color: #000;
}
</style>

</head>
<body>

<div class="container">

<%
Integer farmer_id = (Integer) session.getAttribute("loggedInfarmer_id");

if(farmer_id == null){
    out.println("<h3 style='color:red;text-align:center;'>Please login first!</h3>");
    return;
}

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");
    con = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE","project","project");

    ps = con.prepareStatement("SELECT * FROM farmer WHERE farmer_id=?");
    ps.setInt(1, farmer_id);
    rs = ps.executeQuery();

    if(rs.next()){
%>

<h2>🌾 Edit Farmer Profile</h2>

<form action="update_profile_controler.jsp" method="post">

    <label>Name</label>
    <input type="text" name="name" value="<%=rs.getString("farmer_name")%>" required />

    <label>Email</label>
    <input type="email" name="email" value="<%=rs.getString("email")%>" required />

    <label>Password</label>
    <input type="password" name="password" value="<%=rs.getString("password")%>" required />

    <label>Phone Number</label>
    <input type="text" name="phone" value="<%=rs.getLong("phone_number")%>" required />

    <label>Address</label>
    <input type="text" name="address" value="<%=rs.getString("address")%>" required />

    <label>Aadhar Number</label>
    <input type="text" name="aadhar" value="<%=rs.getLong("adhar_number")%>" required />

    <button type="submit">Update Profile</button>

</form>

<a href="profile.jsp" class="back">⬅ Back to Profile</a>

<%
    } else {
        out.println("<h3 style='color:red;'>No profile found!</h3>");
    }

}catch(Exception e){
    out.println("<h3 style='color:red;'>Error: "+ e.getMessage() +"</h3>");
}
%>



</body>
</html>
	