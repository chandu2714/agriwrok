<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>viewall_vendors</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="./CSS/viewall_vendors.css"/>
</head>
<body>
<%-- <% 
 String GET_ALL_VENDORS = "select * from vendor";
   
    try {
        
    		Class.forName("oracle.jdbc.driver.OracleDriver");
    		Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","project","project");
    		PreparedStatement ps = conn.prepareStatement(GET_ALL_VENDORS);
    	    ResultSet rs = ps.executeQuery(); %>
    	    
    	    <table>
    	       <tr>
    	          <th>vendor_id</th>
    	          <th>vendor_name</th>
    	          <th>owner_name</th>
    	          <th>Email</th>
    	          <th>password</th>
    	          <th>phone_number</th>
    	          <th>location</th>
    	          <th>price_for_member</th>
    	          <th>pincode</th>
    	          <th>workforce_count</th>
    	          <th>rating</th>
    	          </tr>
    	          </table>
    	    
    	     <%   while(rs.next()){ %>
    	            
    	            <tr>
    	             <td><%=rs.getInt(1)%></td>
    	             <td><%=rs.getString(2)%></td>
    	             <td><%=rs.getString(3)%></td>
    	             <td><%=rs.getString(4)%></td>
    	             <td><%=rs.getString(5)%></td>
    	             <td><%=rs.getLong(6)%></td>
    	             <td><%=rs.getString(7)%></td>
    	             <td><%=rs.getLong(8)%></td>
    	             <td><%=rs.getInt(9)%></td>
    	             <td><%=rs.getInt(10)%></td>
    	             <td><%=rs.getInt(11)%></td>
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

        <h2>🚜 Vendor Details</h2>

        <div class="table-container">
        <table class="table table-bordered table-hover text-center">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Vendor</th>
                    <th>Owner</th>
                    <th>Email</th>
                    <th>Password</th>
                    <th>Phone</th>
                    <th>Location</th>
                    <th>Price</th>
                    <th>Pincode</th>
                    <th>Workers</th>
                    <th>Rating</th>
                </tr>
            </thead>
            <tbody>

<%
String GET_ALL_VENDORS = "select * from vendor";

try {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    Connection conn = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE","project","project");

    PreparedStatement ps = conn.prepareStatement(GET_ALL_VENDORS);
    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

                <tr>
                    <td><%=rs.getInt(1)%></td>
                    <td><%=rs.getString(2)%></td>
                    <td><%=rs.getString(3)%></td>
                    <td><%=rs.getString(4)%></td>

                    <!-- Hide password -->
                    <td>******</td>

                    <td><%=rs.getLong(6)%></td>
                    <td><%=rs.getString(7)%></td>
                    <td>₹ <%=rs.getLong(8)%></td>
                    <td><%=rs.getInt(9)%></td>
                    <td><%=rs.getInt(10)%></td>

                    <!-- Rating stars -->
                    <td>
                        ⭐ <%=rs.getInt(11)%>/5
                    </td>
                </tr>

<%
    }

    conn.close();
} catch(Exception e){
%>

    <tr>
        <td colspan="11" style="color:red;">Error loading vendor data</td>
    </tr>

<%
    e.printStackTrace();
}
%>

            </tbody>
        </table>
        </div>

    </div>
</div>

</body>
</html>
