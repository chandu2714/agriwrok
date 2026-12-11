<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>registration_farmer_controler</title>
</head>
<body>
<%

String name =request. getParameter("farmer_name");
String Email =request.getParameter("Email");
String password =request.getParameter("password");
String phoneNumber=request.getParameter("phone_number");
long phone_number =Long.parseLong(phoneNumber);
String address = request.getParameter("address");
String adharNumber=request.getParameter("adhar_number");
long adhar_number =Long.parseLong(adharNumber);

 /*System.out.println(name);
System.out.println(Email);
System.out.println(password);
System.out.println(phone number);
System.out.println(adhar number);
System.out.println(address);
System.out.println(name); */


 String  FARMERREGISTRATION = "insert into farmer values(FARMER_ID.nextval,?,?,?,?,?,?,SYSDATE)";

if(role.equals("farmer")){
    registration = "select * from farmer where Email=? and password=?";
}else if(role.equals("vendor")){
    registration = "select * from vendor where Email=? and password=?";
}


 

try{
	Class.forName("oracle.jdbc.driver.OracleDriver");
	Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","project","project");
	PreparedStatement ps = con.prepareStatement(FARMERREGISTRATION);
	
	ps.setString(1,name);
	ps.setString(2,Email);
	ps.setString(3,password);
	ps.setLong(4,phone_number);
	ps.setString(5,address);
	ps.setLong(6,adhar_number);
	
	
	int i = ps.executeUpdate();
	if(i > 0) {
		out.println("<center><h3 style='color:green; '>Farmer registration successfully</h3></center>");
		out.println("<center><a href = 'admin.jsp'> Home </a></center>");
		out.print("&nbsp;&nbsp;&nbsp;&nbsp;");
		out.println("<center><a href = 'login.jsp'> Back </a></center>");
		
	}else{
		out.println("<center><h3 style='color:red; '>Farmer registration failed</h3></center>");
		out.println("<center><a href = 'admin.jsp'> Home </a></center>");
		out.print("&nbsp;&nbsp;&nbsp;&nbsp;");
		out.println("<center><a href = 'login.jsp'> Back </a></center>");
		
	
	}
	
	}catch(Exception e){
		e.printStackTrace();
		out.println("<center><h3 style='color:red; '>Farmer registration failed</h3></center>");
		out.println("<center><a href = 'admin.jsp'> Home </a></center>");
		out.print("&nbsp;&nbsp;&nbsp;&nbsp;");
		out.println("<center><a href = 'login.jsp'> Back </a></center>");
		}

%>

</body>
</html>