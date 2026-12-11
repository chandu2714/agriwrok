<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>addvendor_controler</title>
</head>
<body>
<%
String vendor_name =request.getParameter("vendor_name");
String name =request.getParameter("owner Name");
String Email =request.getParameter("Email");
String password =request.getParameter("password");
String phoneNumber=request.getParameter("phone_number");
long phone_number =Long.parseLong(phoneNumber);
String location = request.getParameter("location");
String priceformember= request.getParameter("pricefor_member");
String pincode = request.getParameter("pincode");
String workforce_count = request.getParameter("workforce_count");
String rating = request.getParameter("rating");


 /*System.out.println(name);
System.out.println(Email);
System.out.println(password);
System.out.println(phone number);
System.out.println(address);
System.out.println(name); */


String ADDVENDOR = "insert into vendor values(VENDOR_ID.NEXTVAL,?,?,?,?,?,?,?,?,?,?,SYSDATE)";


try{
	Class.forName("oracle.jdbc.driver.OracleDriver");
	Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","project","project");
	PreparedStatement ps = con.prepareStatement(ADDVENDOR);
	ps.setString(1,name);
	ps.setString(2,name);
	ps.setString(3,Email);
	ps.setString(4,password);
	ps.setLong(5,phone_number);
	ps.setString(6,location);
	ps.setString(7,priceformember);
	ps.setString(8,pincode);
	ps.setString(9,workforce_count);
	ps.setString(10,rating);
	
	int i = ps.executeUpdate();
	if(i > 0) {
		out.println("<center><h3 style='color:green; '>vendor added successfully</h3></center>");
		out.println("<center><a href = 'admin.jsp'> Home </a></center>");
		out.print("&nbsp;&nbsp;&nbsp;&nbsp;");
		out.println("<center><a href = 'addvendor.jsp'> Back </a></center>");
		
	}else{
		out.println("<center><h3 style='color:red; '>vendor added failed</h3></center>");
		out.println("<center><a href = 'admin.jsp'> Home </a></center>");
		out.print("&nbsp;&nbsp;&nbsp;&nbsp;");
		out.println("<center><a href = 'addvendor.jsp'> Back </a></center>");
		
	
	}
	
	}catch(Exception e){
		e.printStackTrace();
		out.println("<center><h3 style='color:red; '>vendor added failed</h3></center>");
		out.println("<center><a href = 'admin.jsp'> Home </a></center>");
		out.print("&nbsp;&nbsp;&nbsp;&nbsp;");
		out.println("<center><a href = 'addvendor.jsp'> Back </a></center>");
		}

%>

</body>
</html>