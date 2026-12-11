 <%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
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
String Email = request.getParameter("Email");
String password = request.getParameter("password");
String role = request.getParameter("role");

String LOGIN = "";


if(role.equals("admin")){
    LOGIN = "select * from admin where Email=? and password=?";
}else if(role.equals("vendor")){
    LOGIN = "select * from vendor where Email=? and password=?";
}else if(role.equals("farmer")){
    LOGIN = "select * from farmer where Email=? and password=?";
}


    try{
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","project","project");
        PreparedStatement ps = con.prepareStatement(LOGIN);
        ps.setString(1, Email);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();

        if(rs.next()){
        	System.out.println("login success");
        	int loggedInfarmer_id =rs.getInt(1);
        	String loggedInfarmer_name =rs.getString(2);
        	String loggedInEmail =rs.getString(3);
        	
        	
        	session.setAttribute("loggedInfarmer_id", loggedInfarmer_id);
        	session.setAttribute("loggedInfarmer_name", loggedInfarmer_name);
        	session.setAttribute("loggedInfarmerEmail", loggedInEmail);
        	
        	
        	if(role.equals("vendor")) {

        	    int loggedInvendor_id = rs.getInt("vendor_id");        // vendor_id column
        	    String loggedInvendor_name = rs.getString("vendor_name"); // vendor_name column
        	    String loggedInvendorEmail = rs.getString("Email");     // Email column

        	    session.setAttribute("loggedInvendor_id", loggedInvendor_id);
        	    session.setAttribute("loggedInvendor_name", loggedInvendor_name);
        	    session.setAttribute("loggedInvendorEmail", loggedInvendorEmail);

        	    response.sendRedirect("vendor_home.jsp");
        	}
           
        	if(role.equals("admin")){
        	    response.sendRedirect("admin.jsp");
        	}else if(role.equals("vendor")){
        	    response.sendRedirect("vendor_home.jsp");
        	}else if(role.equals("farmer")){
        	    response.sendRedirect("farmer_home.jsp");
        	}

        }else{
%>
            <h3 style="color:red;text-align:center;">Invalid Email or Password</h3>
<%
        }

    }catch(Exception e){
        e.printStackTrace();
    }


%>
 

</body>
</html> 
<%-- <%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Login Controller</title>
</head>
<body>

<%
String farmerEmail = request.getParameter("Email");
String password = request.getParameter("password");
String role = request.getParameter("role");

System.out.println("EMAIL: " + farmerEmail);
System.out.println("PASSWORD: " + password);
System.out.println("ROLE VALUE: " + role);

String LOGIN = "";

if("admin".equals(role)){
    LOGIN = "SELECT * FROM admin WHERE EMAIL=? AND PASSWORD=?";
}else if("vendor".equals(role)){
    LOGIN = "SELECT * FROM vendor WHERE EMAIL=? AND PASSWORD=?";
}else if("farmer".equals(role)){
    LOGIN = "SELECT * FROM farmer WHERE EMAIL=? AND PASSWORD=?";
}else{
    out.println("<h3 style='color:red;text-align:center;'>Role not selected</h3>");
    return;
}

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{
    Class.forName("oracle.jdbc.driver.OracleDriver");
    con = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE","project","project");

    ps = con.prepareStatement(LOGIN);
    ps.setString(1, farmerEmail);
    ps.setString(2, password);

    rs = ps.executeQuery();

    if(rs.next()){
        System.out.println("LOGIN SUCCESS");

        // ✅ Store session (only needed values)
        session.setAttribute("loggedInfarmer_id", rs.getInt(1));
        session.setAttribute("loggedInfarmer_name", rs.getString(2));
        session.setAttribute("loggedInfarmerEmail", rs.getString(3));

        // ✅ REDIRECT BASED ON ROLE
        if("admin".equals(role)){
            response.sendRedirect("admin.jsp");
            return;
        }else if("vendor".equals(role)){
            response.sendRedirect("vendor_home.jsp");
            return;
        }else if("farmer".equals(role)){
            response.sendRedirect("farmer_home.jsp");
            return;
        }

    }else{
%>
        <h3 style="color:red;text-align:center;">Invalid Email or Password</h3>
<%
    }

}catch(Exception e){
    e.printStackTrace();
    out.println("<h3 style='color:red;text-align:center;'>Error: "+e.getMessage()+"</h3>");
}
finally{
    try{ if(rs!=null) rs.close(); }catch(Exception e){}
    try{ if(ps!=null) ps.close(); }catch(Exception e){}
    try{ if(con!=null) con.close(); }catch(Exception e){}
}
%>

</body>
</html> --%>