<%-- <%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body> --%>
<%-- <%

String GET_VENDOR_BY_ID = "select * from vendor where vendor_id =?";

Integer vendr_id = (Integer) session.getAttribute("loggedInvendor_id");


try{
	Class.forName("oracle.jdbc.driver.OracleDriver");
	Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","project","project");
	PreparedStatement ps = con.prepareStatement(GET_VENDOR_BY_ID);
	ps.setInt(1,vendor_id);
	
	ResultSet rs = ps.executeQuery();
	if(rs.next()){
	%>
	
	
	
	<table>
<tr><td class="label">vendor ID</td><td><%=rs.getInt("vendor_id") %></td></tr>
<tr><td class="label">Name</td><td><%=rs.getString("vendor_name") %></td></tr>
<tr><td class="label">owner_Name</td><td><%=rs.getString("owner_name") %></td></tr>
<tr><td class="label">Email</td><td><%=rs.getString("Email") %></td></tr>
<tr><td class="label">Password</td><td><%=rs.getString("password") %></td></tr>
<tr><td class="label">Phone Number</td><td><%=rs.getLong("phone_number") %></td></tr>
<tr><td class="label">location</td><td><%=rs.getString("location") %></td></tr>
<tr><td class="label">price_for_member</td><td><%=rs.getLong("price_for_member") %></td></tr>
<tr><td class="label">pincode</td><td><%=rs.getString("pincode") %></td></tr>
<tr><td class="label">workforce_count</td><td><%=rs.getString("workforce_count") %></td></tr>
<tr><td class="label">rating</td><td><%=rs.getString("rating") %></td></tr>
</table>
	

	
	}catch(Exception e){
		e.printStackTrace();}
		%>
 
 --%>
 <%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Vendor Profile</title>

<style>
body {
    font-family: Arial;
    background-color: #f2f2f2;
}

.container {
    width: 55%;
    margin: auto;
    margin-top: 40px;
    background: white;
    padding: 25px;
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
    width: 40%;
}
</style>

</head>
<body>

<div class="container">
<h2>Vendor Profile</h2>

<%
String GET_VENDOR_BY_ID = "SELECT * FROM vendor WHERE vendor_id = ?";

Integer vendor_id = (Integer) session.getAttribute("loggedInvendor_id");

if(vendor_id == null){
    out.println("<h3 style='color:red;'>Please login first!</h3>");
} else {

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");
    con = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE","project","project");

    ps = con.prepareStatement(GET_VENDOR_BY_ID);
    ps.setInt(1, vendor_id);

    rs = ps.executeQuery();

    if(rs.next()){
%>

<table>
<tr><td class="label">Vendor ID</td><td><%=rs.getInt("vendor_id") %></td></tr>
<tr><td class="label"> Name</td><td><%=rs.getString("vendor_name") %></td></tr>
<tr><td class="label">Owner Name</td><td><%=rs.getString("owner_name") %></td></tr>
<tr><td class="label">email</td><td><%=rs.getString("Email") %></td></tr>

<tr><td class="label">Password</td><td>********</td></tr>

<tr><td class="label">Phone Number</td><td><%=rs.getLong("phone_number") %></td></tr>
<tr><td class="label">Location</td><td><%=rs.getString("location") %></td></tr>
<tr><td class="label">Price Per Member</td><td><%=rs.getLong("price_for_member") %></td></tr>
<tr><td class="label">Pincode</td><td><%=rs.getString("pincode") %></td></tr>
<tr><td class="label">Workforce Count</td><td><%=rs.getString("workforce_count") %></td></tr>
<tr><td class="label">Rating</td><td><%=rs.getString("rating") %></td></tr>
</table>

<%
    } else {
        out.println("<h3>No Vendor Found!</h3>");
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
    <a href="vendor_home.jsp">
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
