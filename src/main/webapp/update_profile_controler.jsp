<%@page import="java.sql.DriverManager"%>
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
<body>


<%
Integer farmer_id = (Integer) session.getAttribute("loggedInfarmer_id");

String name = request.getParameter("name");
String email = request.getParameter("email");
String password = request.getParameter("password");
String phone = request.getParameter("phone");
String address = request.getParameter("address");
String aadhar = request.getParameter("aadhar");

Connection con = null;
PreparedStatement ps = null;

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");
    con = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE","project","project");

    String sql = "UPDATE farmer SET farmer_name=?, email=?, password=?, phone_number=?, address=?, adhar_number=? WHERE farmer_id=?";
    
    ps = con.prepareStatement(sql);

    ps.setString(1, name);
    ps.setString(2, email);
    ps.setString(3, password);
    ps.setLong(4, Long.parseLong(phone));
    ps.setString(5, address);
    ps.setLong(6, Long.parseLong(aadhar));
    ps.setInt(7, farmer_id);

    int i = ps.executeUpdate();

    if(i > 0){
        out.println("<center><h3 style='color:green;'>Profile Updated Successfully!</h3></center>");
        out.println("<center><a href='admin.jsp'>home</a></center>");
		out.println("&nbsp;&nbsp;&nbsp;&nbsp;");
		out.println("<center><a href='farmer_home.jsp'>back</a></center>");
    } else {
        out.println("<center><h3 style='color:red;'>Update Failed!</h3></center>");
        out.println("<center><a href='admin.jsp'>home</a></center>");
		out.println("&nbsp;&nbsp;&nbsp;&nbsp;");
		out.println("<center><a href='farmer_home.jsp'>back</a></center>");
        
    }

}catch(Exception e){
    out.println(e);
    out.println("<center><h3 style='color:red;'>Update Failed!</h3></center>");
    out.println("<center><a href='admin.jsp'>home</a></center>");
	out.println("&nbsp;&nbsp;&nbsp;&nbsp;");
	out.println("<center><a href='farmer_home.jsp'>back</a></center>");
}
%>


</body>
</html>