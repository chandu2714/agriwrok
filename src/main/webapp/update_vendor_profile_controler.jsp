<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@page import="java.sql.*"%>

<%
Integer vendor_id = (Integer) session.getAttribute("loggedInvendor_id");

String vendor_name = request.getParameter("vendor_name");
String owner_name = request.getParameter("owner_name");
String email = request.getParameter("email");
String password = request.getParameter("password");
String phone = request.getParameter("phone");
String location = request.getParameter("location");
String price = request.getParameter("price");
String pincode = request.getParameter("pincode");
String workforce = request.getParameter("workforce");
String rating = request.getParameter("rating");

Connection con = null;
PreparedStatement ps = null;

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");
    con = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE","project","project");

    String sql = "UPDATE vendor SET vendor_name=?, owner_name=?, email=?, password=?, phone_number=?, location=?, price_for_member=?, pincode=?, workforce_count=?, rating=? WHERE vendor_id=?";

    ps = con.prepareStatement(sql);

    ps.setString(1, vendor_name);
    ps.setString(2, owner_name);
    ps.setString(3, email);
    ps.setString(4, password);
    ps.setLong(5, Long.parseLong(phone));
    ps.setString(6, location);
    ps.setLong(7, Long.parseLong(price));
    ps.setString(8, pincode);
    ps.setString(9, workforce);
    ps.setString(10, rating);
    ps.setInt(11, vendor_id);

    int i = ps.executeUpdate();

    if(i > 0){
        out.println("<center><h3 style= 'color:green;'>Profile Updated Successfully!</h3></center>");
        out.println("<center><a href='admin.jsp'>home</a></center>");
		out.println("&nbsp;&nbsp;&nbsp;&nbsp;");
		out.println("<center><a href='vendor_home.jsp'>back</a></center>");
    } else {
        out.println("<center><h3 style='color:red;'>Update Failed!</h3></center>");
        out.println("<center><a href='admin.jsp'>home</a></center>");
		out.println("&nbsp;&nbsp;&nbsp;&nbsp;");
		out.println("<center><a href='vendor_home.jsp'>back</a></center>");
    }

}catch(Exception e){
    out.println("<center><h3 style='color:red;'>Error: "+e.getMessage()+"</h3></center>");
    out.println("<center><a href='admin.jsp'>home</a></center>");
	out.println("&nbsp;&nbsp;&nbsp;&nbsp;");
	out.println("<center><a href='vendor_home.jsp'>back</a></center>");
    
}
%>


</body>
</html>