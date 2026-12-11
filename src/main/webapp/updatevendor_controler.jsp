<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>updatevendor_controler</title>
</head>
<body>
 <%
 String vendors_id = request.getParameter("vendor_id");
 int vendor_id = Integer.parseInt(vendors_id);
String name = request.getParameter("vendor_name");
String Name = request.getParameter("owner_name");
String Email = request.getParameter("Email"); 
String password = request.getParameter("password");
String phone_Number = request.getParameter("phone_number");
long phone_number =Long.parseLong(phone_Number);
String location = request.getParameter("location");
String price_for_members = request.getParameter("price_for_member");
long price_for_member =Long.parseLong(price_for_members);
String  pincodes = request.getParameter("pincode");
int  pincode =Integer.parseInt(pincodes);
String  workforce_counts = request.getParameter("workforce_count");
int  workforce_count =Integer.parseInt(workforce_counts);
String ratings = request.getParameter("rating");
int rating =Integer.parseInt(ratings);


String UPDATEVENDOR = "update vendor set vendor_name=?,owner_name=?,Email=?,password=?,phone_number=?,location=?,price_for_member=?,pincode=?,workforce_count=?,rating=? where vendor_id=?";


try{
	Class.forName("oracle.jdbc.driver.OracleDriver");
	Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","project","project");
	PreparedStatement ps = con.prepareStatement(UPDATEVENDOR);
	ps.setString(1,name);
	ps.setString(2,Name);
	ps.setString(3,Email);
	ps.setString(4,password);
	ps.setLong(5,phone_number);
	ps.setString(6,location);
	ps.setLong(7,price_for_member);
	ps.setInt(8,pincode);
	ps.setInt(9,workforce_count);
	ps.setInt(10,rating );
	ps.setInt(11,vendor_id );
	
	
	
	int i = ps.executeUpdate();
	if(i>0) {
		
		out.println("<center><h3 style= 'color:green;'>vendor updated successfully</h3></center>");
		out.println("<center><a href='admin.jsp'>home</a></center>");
		out.println("&nbsp;&nbsp;&nbsp;&nbsp;");
		out.println("<center><a href='searchvendor.jsp'>back</a></center>");
		}else{
			out.println("<center><h3 style='color:red; '>vendor updated failed</h3></center>");
			out.println("<center><a href = 'admin.jsp'> Home </a></center>");
			out.print("&nbsp;&nbsp;&nbsp;&nbsp;");
			out.println("<center><a href = 'searchvendor.jsp'> Back </a></center>");
			
		}
}catch(Exception e){
	e.printStackTrace();
	out.println("<center><h3 style='color:red; '>vendor updated failed</h3></center>");
	out.println("<center><a href = 'admin.jsp'> Home </a></center>");
	out.print("&nbsp;&nbsp;&nbsp;&nbsp;");
	out.println("<center><a href = 'searchvendor.jsp'> Back </a></center>");
	
}
%>



</body>
</html>