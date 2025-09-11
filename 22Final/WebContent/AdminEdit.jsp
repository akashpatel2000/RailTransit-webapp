
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1" %>
<%@ page import="java.io.*,java.util.*,java.sql.*"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	<%	
	String firstName = request.getParameter("firstName");
	String lastName = request.getParameter("lastName");
	
	String SSN = request.getParameter("SSN");
	String username = request.getParameter("username");
	String password = request.getParameter("password");


			
		
		try {
				
			java.lang.Class.forName("com.mysql.jdbc.Driver");
			Class.forName("com.mysql.jdbc.Driver");
			Connection conn = DriverManager.getConnection("jdbc:mysql://cs336group22.c21xmdohhtdp.us-east-2.rds.amazonaws.com:3306/RAILWAY_REGISTRATION_FINAL","username", "password");
			Statement st=conn.createStatement();
             PreparedStatement ps = null;
			
				
			ResultSet rs=st.executeQuery("select DISTINCT * from Employee where username='"+username+"'");
			rs.next();
			if(rs.getString("username").equals(username))
			{
			String sql ="Update Employee set firstName='"+firstName+"'Where username ='"+username+"'";
			String sql2 ="Update Employee set lastName='"+lastName+"'Where username='"+username+"'";
			String sql8 ="Update Employee set SSN='"+SSN+"'Where username='"+username+"'";
			String sql10 ="Update Employee set password='"+password+"'Where username='"+username+"'";

			if(firstName !=null){
			st.executeUpdate(sql);
			}
			if( lastName!= null){
			st.executeUpdate(sql2);
			}
			
			if(SSN!= null){
					st.executeUpdate(sql8);
					}
			if(password!= null){
				st.executeUpdate(sql10);
				}
			out.println("Edited succeed");
			}
			
	}catch(Exception e){
		out.println("Error");
		System.out.println(e);
	}
		
		
		%>
</body>
</html>