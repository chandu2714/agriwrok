<%--  <%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>view my profile</title>
</head>
<body>


<%

String GET_FARMER_BY_ID = "select * from farmer where farmer_id =?";

Integer farmer_id = (Integer) session.getAttribute("loggedInfarmer_id");


try{
	Class.forName("oracle.jdbc.driver.OracleDriver");
	Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","project","project");
	PreparedStatement ps = con.prepareStatement(GET_FARMER_BY_ID);
	ps.setInt(1,farmer_id);
	
	ResultSet rs = ps.executeQuery();
	if(rs.next()){
	%>
	
	
	
	<table>
	<tr><td>farmer_id</td><td><%=rs.getInt(1) %> </td></tr>
	<tr><td>name</td><td><%=rs.getString(2) %></td></tr>
	<tr><td>Email</td><td><%=rs.getString(3) %></td></tr>
	<tr><td>password</td><td><%=rs.getString(4) %></td></tr>
	<tr><td>phone_number</td><td><%=rs.getLong(5) %></td></tr>
	<tr><td>address</td><td><%=rs.getString(6) %></td></tr>
	<tr><td>adhar_number</td><td><%=rs.getLong(7) %></td></tr>
	
	</table>
	

	
	}catch(Exception e){
		e.printStackTrace();}
		%>
 
 
</body>
</html>  --%>
 <%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>My Profile</title>

<style>
body {
    font-family: Arial;
    background-color: #f2f2f2;
}

.container {
    width: 50%;
    margin: auto;
    margin-top: 50px;
    background: white;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0px 0px 10px gray;
}

h2 {
    text-align: center;
    color: green;
}

table {
    width: 100%;
    border-collapse: collapse;
}

td {
    padding: 10px;
    border-bottom: 1px solid #ddd;
}

.label {
    font-weight: bold;
    color: #333;
}

</style>

</head>
<body>

<div class="container">
<h2>Farmer Profile</h2>

<%
String GET_FARMER_BY_ID = "SELECT * FROM farmer WHERE farmer_id = ?";

Integer farmer_id = (Integer) session.getAttribute("loggedInfarmer_id");

if(farmer_id == null){
    out.println("<h3 style='color:red;'>Please login first!</h3>");
} else {

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");
    con = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE","project","project");

    ps = con.prepareStatement(GET_FARMER_BY_ID);
    ps.setInt(1, farmer_id);

    rs = ps.executeQuery();

    if(rs.next()){
%>

<table>
<tr><td class="label">Farmer ID</td><td><%=rs.getInt("farmer_id") %></td></tr>
<tr><td class="label">Name</td><td><%=rs.getString("farmer_name") %></td></tr>
<tr><td class="label">Email</td><td><%=rs.getString("email") %></td></tr>
<tr><td class="label">Password</td><td><%=rs.getString("password") %></td></tr>
<tr><td class="label">Phone Number</td><td><%=rs.getLong("phone_number") %></td></tr>
<tr><td class="label">Address</td><td><%=rs.getString("address") %></td></tr>
<tr><td class="label">Aadhar Number</td><td><%=rs.getLong("adhar_number") %></td></tr>
</table>

<%
    } else {
        out.println("<h3>No profile found!</h3>");
    }

}catch(Exception e){
    out.println("<h3 style='color:red;'>Error: "+ e.getMessage() +"</h3>");
} finally {
    if(rs != null) try { rs.close(); } catch(Exception e){}
    if(ps != null) try { ps.close(); } catch(Exception e){}
    if(con != null) try { con.close(); } catch(Exception e){}
}
}
%>
<div style="text-align:center; margin-top:20px;">
    <a href="farmer_home.jsp">
        <button style="
            padding:10px 20px;
            background-color:#4CAF50;
            color:white;
            border:none;
            border-radius:5px;
            cursor:pointer;">
            ⬅ Back to Home
        </button>
    </a>
</div>


 
</body>
</html>