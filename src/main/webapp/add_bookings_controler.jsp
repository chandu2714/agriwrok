<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>add_bookings_controler</title>
</head>
<body>
<%

String farmer_name =request. getParameter("farmer_name");
String vendors_id = request.getParameter("vendor_id");
int vendor_id =Integer.parseInt(vendors_id);
String vendor_name =request. getParameter("vendor_name");
String booking_date =request. getParameter("booking_date");
String working_date =request.getParameter("working_date");
String Number_of_workers =request.getParameter("number_of_workers");
int number_of_workers =Integer.parseInt(Number_of_workers);
String status =request.getParameter("status");
String payment_type = request.getParameter("payment_type");
String total_Amount =request.getParameter("total_amount");
long total_amount =Long.parseLong(total_Amount);
String payment_details =request. getParameter("payment_details");
String account_number =request. getParameter("account_number");
String account_holder_name =request. getParameter("account_holder_name");
String bank_name=request. getParameter("bank_name");
String ifsc_code =request. getParameter("ifsc_code");


 /*System.out.println(name);
System.out.println(Email);
System.out.println(password);
System.out.println(phone number);
System.out.println(adhar number);
System.out.println(address);
System.out.println(name); */

 String  ADDBOOKING= "insert into booking values(BOOKING_ID.nextval,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
 

try{
	Class.forName("oracle.jdbc.driver.OracleDriver");
	Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","project","project");
	PreparedStatement ps = con.prepareStatement(ADDBOOKING);
	
	ps.setString(1,farmer_name);
	ps.setInt(2,vendor_id);
	ps.setString(3,vendor_name);
	ps.setString(4,booking_date);
	ps.setString(5,working_date);
	ps.setInt(6,number_of_workers);
	ps.setString(7,status);
	ps.setString(8,payment_type);
	ps.setLong(9,total_amount);
	ps.setString(10,payment_details);
	ps.setString(11,account_number);
	ps.setString(12,account_holder_name);
	ps.setString(13,bank_name);
	ps.setString(14,ifsc_code);
	
	
	
	int i = ps.executeUpdate();
	if(i > 0) {
		out.println("<center><h3 style='color:green; '>booking added successfully</h3></center>");
		out.println("<center><a href = 'admin.jsp'> Home </a></center>");
		out.print("&nbsp;&nbsp;&nbsp;&nbsp;");
		out.println("<center><a href = 'addbooking.jsp'> Back </a></center>");
		
	}else{
		out.println("<center><h3 style='color:red; '>booking added failed</h3></center>");
		out.println("<center><a href = 'admin.jsp'> Home </a></center>");
		out.print("&nbsp;&nbsp;&nbsp;&nbsp;");
		out.println("<center><a href = 'addbooking.jsp'> Back </a></center>");
		
	
	}
	
	}catch(Exception e){
		e.printStackTrace();
		out.println("<center><h3 style='color:red; '>booking added failed</h3></center>");
		out.println("<center><a href = 'admin.jsp'> Home </a></center>");
		out.print("&nbsp;&nbsp;&nbsp;&nbsp;");
		out.println("<center><a href = 'addbooking.jsp'> Back </a></center>");
		}

%>


</body>
</html>