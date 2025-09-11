<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1" %>
<%@ page import="java.io.*,java.util.*,java.sql.*"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Post Question</title>
</head>
<body>

    <%--  <%  if(request.getParameter("submit")!= null){%>
		 <h1> Your questions have been recorded.</h1>
	<% } %>  --%>
<%
	String firstName = request.getParameter("fname");
	String lastName = request.getParameter("lname");
	String email = request.getParameter("email");
	String username = request.getParameter("username");
	String title = request.getParameter("title");
	String concerns = request.getParameter("questions");
	int res_id = -1;
	try{
		res_id = Integer.parseInt(request.getParameter("res_id"));	
	}catch(Exception e){
		
	}
	/* out.println(firstName);
	out.println(lastName);
	out.println(email);
	out.println(username);
	out.println(title);
	out.println(questions);  */
	
	try {
		Class.forName("com.mysql.jdbc.Driver");
		Connection conn = DriverManager.getConnection("jdbc:mysql://cs336group22.c21xmdohhtdp.us-east-2.rds.amazonaws.com:3306/RAILWAY_REGISTRATION_FINAL","username", "password");
		Statement stmt=conn.createStatement();
		String query = "select max(unique_id) from CustomerService";
		ResultSet maxID = stmt.executeQuery(query);
		String maxUID = "";
		while(maxID.next()){
			maxUID = maxID.getString(1);
		}
		int uni_id = Integer.parseInt(maxUID) + 2; 
		PreparedStatement stmt1 = conn.prepareStatement("Insert into CustomerService (unique_id, res_id, username, title, concerns,answers) Values (?, ?, ?, ?, ?, ?)");
		stmt1.setInt(1, uni_id);
		if(res_id == -1){
			stmt1.setString(2, null);
		}else{
			stmt1.setInt(2, res_id);
		}
		stmt1.setString(3, username);
		stmt1.setString(4, title);
		stmt1.setString(5, concerns);
		stmt1.setString(6, null);
		stmt1.executeUpdate();
		%>  
		<p style="color:blue;">Your question has been recorded. Customer Representative will help you as soon as possible.</p>
		<% 
	} catch (Exception e) {
		e.printStackTrace();
		out.println("Error" + e.getMessage());
	}
%>

</body>
</html>