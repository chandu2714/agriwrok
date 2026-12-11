<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>updatefarmer_controler</title>
</head>
<body>
<%
String farmers_id = request.getParameter("farmer_id");
int farmer_id =Integer.parseInt(farmers_id);
String farmer_name = request.getParameter("farmer_name");
String Email = request.getParameter("Email"); 
String password = request.getParameter("password");
String phone_Number = request.getParameter("phone_number");
long phone_number =Long.parseLong(phone_Number);
String address = request.getParameter("address");
String adharnumber = request.getParameter("adhar_number");
long adhar_number =Long.parseLong(adharnumber);


String UPDATEFARMER = "update farmer set farmer_name=?,Email=?,password=?,phone_number=?,address=?,adhar_number=? where farmer_id=?";


try{
	Class.forName("oracle.jdbc.driver.OracleDriver");
	Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","project","project");
	PreparedStatement ps = con.prepareStatement(UPDATEFARMER);
	ps.setString(1,farmer_name);
	ps.setString(2,Email);
	ps.setString(3,password);
	ps.setLong(4,phone_number);
	ps.setString(5,address);
	ps.setLong(6,adhar_number);
	ps.setInt(7,farmer_id);
	
	
	int i = ps.executeUpdate();
	if(i>0) {
		
		out.println("<center><h3 style= 'color:green;'>farmer updated successfully</h3></center>");
		out.println("<center><a href='admin.jsp'>home</a></center>");
		out.println("&nbsp;&nbsp;&nbsp;&nbsp;");
		out.println("<center><a href='addfarmer.jsp'>back</a></center>");
		}
}catch(Exception e){
	e.printStackTrace();
	out.println("<center><h3 style='color:red; '>farmer updated failed</h3></center>");
	out.println("<center><a href = 'admin.jsp'> Home </a></center>");
	out.print("&nbsp;&nbsp;&nbsp;&nbsp;");
	out.println("<center><a href = 'addfarmer.jsp'> Back </a></center>");
	
}
%>

</body>
</html>