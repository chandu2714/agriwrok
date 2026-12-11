<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="javax.naming.spi.DirStateFactory.Result"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>view all farmers</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/viewall_farmers.css"/>
</head>

<%-- <% 
String GET_ALL_FARMERS = "select * from farmer";
   
    try {
        
    		Class.forName("oracle.jdbc.driver.OracleDriver");
    		Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","project","project");
    		PreparedStatement ps = conn.prepareStatement(GET_ALL_FARMERS);
    	    ResultSet rs = ps.executeQuery(); %>
    	    
    	    <table>
    	       <tr>
    	          <th>farmer_id</th>
    	          <th>farmer_name</th>
    	          <th>Email</th>
    	          <th>password</th>
    	          <th>phone_number</th>
    	          <th>address</th>
    	          <th>adhar_number</th>
    	          </tr>
    	          </table>
    	    
    	     <%   while(rs.next()){ %>
    	            
    	            <tr>
    	             <td><%=rs.getInt(1)%></td>
    	             <td><%=rs.getString(2)%></td>
    	             <td><%=rs.getString(3)%></td>
    	             <td><%=rs.getString(4)%></td>
    	             <td><%=rs.getLong(5)%></td>
    	             <td><%=rs.getString(6)%></td>
    	             <td><%=rs.getLong(7)%></td>
    	             </tr>
    	             
    	    	
    	  <%  }

    } catch(Exception e) {
    	e.printStackTrace();
	}
    
%>
</table> --%>

<body>

<div class="container">
    <div class="card-box">

        <h2>🌾 Farmer Details</h2>

        <table class="table table-bordered table-hover text-center">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Password</th>
                    <th>Phone</th>
                    <th>Address</th>
                    <th>Aadhar</th>
                </tr>
            </thead>
            <tbody>

<%
String GET_ALL_FARMERS = "select * from farmer";

try {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    Connection conn = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE","project","project");

    PreparedStatement ps = conn.prepareStatement(GET_ALL_FARMERS);
    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

                <tr>
                    <td><%=rs.getInt(1)%></td>
                    <td><%=rs.getString(2)%></td>
                    <td><%=rs.getString(3)%></td>

                    <!-- Hide password -->
                    <td>******</td>

                    <td><%=rs.getLong(5)%></td>
                    <td><%=rs.getString(6)%></td>
                    <td><%=rs.getLong(7)%></td>
                </tr>

<%
    }

    conn.close();
} catch(Exception e){
%>

    <tr>
        <td colspan="7" style="color:red;">Error loading data</td>
    </tr>

<%
    e.printStackTrace();
}
%>

            </tbody>
        </table>

    </div>
</div>


</body>           
</html>