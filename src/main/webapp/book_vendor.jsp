<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>book_vendor</title>
</head>
<body>
<%@ page import="java.sql.*" %>
<%
String vendorId = request.getParameter("vendorId");

Connection conn = null;
PreparedStatement ps = null;

try {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    conn = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE","project","project");

    String sql = "INSERT INTO bookings (vendor_id, status) VALUES (?, ?)";
    ps = conn.prepareStatement(sql);
    ps.setString(1, vendorId);
    ps.setString(2, "BOOKED");

    int i = ps.executeUpdate();

    if(i > 0){
%>

        <h2 style="color:green; text-align:center;">
            ✅ Booking Successful for Vendor ID: <%=vendorId%>
        </h2>

<%
    } else {
%>

        <h2 style="color:red; text-align:center;">
            ❌ Booking Failed
        </h2>

<%
    }

} catch(Exception e){
    e.printStackTrace();
} finally {
    if(ps != null) ps.close();
    if(conn != null) conn.close();
}
%>

</body>
</html>