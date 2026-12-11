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


<%-- String DELETEFARMER = "delete from farmer where farmer_id=?";

String farmer_id = request.getParameter("farmer_id");
int farmer_id = Integer.parseInt(farmer_id);



try{
	Class.forName("oracle.jdbc.driver.OracleDriver");
	Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","project","project");
	PreparedStatement ps = con.prepareStatement(DELETEFARMER);
	ps.setInt(1,farmer_id);
	int i = ps.executeUpdate();
	if(i>0) { %>
	<div style="text-align:center;"><h3 style="color:green;">farmer deleted successfully</h3></div>
	<%} else {%>
	     <div style="text-align:center;"><h3 style="color:red;">farmer deletion failed</h3></div>
	
		<% }
	
    }catch (Exception e){ 
	e.printStackTrace();%>
	<div style="text-align:center;"><h3 style="color:green;">farmer deleted successfully</h3></div>
}
%>
<div style="text-align:center">
<h3><a href="deletefarmer.jsp">back</a></h3>
<h3><a href="admin.jsp">home</a></h3>

</div>
 --%>
 <%
String DELETEFARMER = "delete from farmer where farmer_id=?";

String farmer_id_param = request.getParameter("farmer_id");
int farmer_id = 0;

if(farmer_id_param != null && !farmer_id_param.isEmpty()){
    farmer_id = Integer.parseInt(farmer_id_param);
}

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");
    Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","project","project");
    
    PreparedStatement ps = con.prepareStatement(DELETEFARMER);
    ps.setInt(1, farmer_id);

    int i = ps.executeUpdate();

    if(i > 0) {
%>
        <div style="text-align:center;">
            <h3 style="color:green;">farmer deleted successfully</h3>
        </div>
<%
    } else {
%>
        <div style="text-align:center;">
            <h3 style="color:red;">farmer deletion failed</h3>
        </div>
<%
    }

} catch (Exception e){ 
    e.printStackTrace();
%>
    <div style="text-align:center;">
        <h3 style="color:red;">farmer deletion failed</h3>
    </div>
<%
}
%>

<div style="text-align:center">
    <h3><a href="deletefarmer.jsp">back</a></h3>
    <h3><a href="admin.jsp">home</a></h3>
</div>
</body>
</html>