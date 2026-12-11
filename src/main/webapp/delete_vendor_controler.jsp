<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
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
String DELETEVENDOR = "delete from vendor where vendor_id=?";

String vendor_id_param = request.getParameter("vendor_id");
int vendor_id = 0;


if(vendor_id_param != null && !vendor_id_param.isEmpty()){
    vendor_id = Integer.parseInt(vendor_id_param);
}

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");
    Connection con = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE","project","project");
    
    PreparedStatement ps = con.prepareStatement(DELETEVENDOR);
    ps.setInt(1, vendor_id);   

    int i = ps.executeUpdate();

    if(i > 0) {
%>
        <div style="text-align:center;">
            <h3 style="color:green;">Vendor deleted successfully</h3>
        </div>
<%
    } else {
%>
        <div style="text-align:center;">
            <h3 style="color:red;">Vendor deletion failed</h3>
        </div>
<%
    }

} catch (Exception e){ 
    e.printStackTrace();
%>
    <div style="text-align:center;">
        <h3 style="color:red;">Vendor deletion failed</h3>
    </div>
<%
}
%>

<div style="text-align:center">
    <h3><a href="deletevendorinform.jsp">Back</a></h3>
    <h3><a href="admin.jsp">Home</a></h3>
</div> 

</body>
</html> 
