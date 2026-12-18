<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="app.css">
<meta charset="ISO-8859-1">
<title>Alert</title>
</head>
<body>
	<%
		ResultSet diff = null;
		String username = request.getParameter("username");
		String password = request.getParameter("password");
		if (username == null || password == null) {
			out.println("Please provide username and password.");
			return;
		}
		try{
			
			Connection conn = new com.railwaysystem.pkg.ApplicationDB().getConnection();
			Statement st=conn.createStatement();

			// Use H2-compatible syntax instead of MySQL-specific commands
			Statement stmt4 = conn.createStatement();
			String q = "select trainId , station_arrival_time , stationId from Train_Schedule where (cast(station_departure_time as timestamp) - cast(station_arrival_time as timestamp)) > INTERVAL '2' HOUR";
			diff = stmt4.executeQuery(q);
			
		}catch(Exception e){
			e.printStackTrace();
			out.println("Error " + e.getMessage());
		}
	%>
	<table BORDER="1" id="table">
	<tr>
		<th>Train ID</th>
		<th>Arrival Time</th>
		<th>Station ID</th>
	</tr>
	
	</table>
	<form method="post" action="welcome.jsp">
		<input type="hidden" id="username" name="username"
			value="<%=username%>"> <input type="hidden" id="password"
			name="password" value="<%=password%>"> <input type="hidden"
			id="click" name="click" value="<%="Sign In"%>">
		<button type="submit"
			style="font-size: 20px; cursor: pointer; background-color: powderblue; margin-left: auto; margin-right: auto; display: block; margin-top: 1%; margin-bottom: 0%">
			Home</button>
	</form>
</body>
</html>
