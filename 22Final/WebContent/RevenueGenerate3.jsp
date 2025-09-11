
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1" %>
<%@ page import="java.io.*,java.util.*,java.sql.*"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Train reservation System</title>
</head>
<body>
	<%
	   
	  
	  
	    String destination_stationID = request.getParameter("destination_stationID");
	    String  stationName = request.getParameter("stationName");
	    String revenue = request.getParameter("revenue");
	%>
	<table >
	<h3>
					list of revenues for destination city:
					<%
				
				
	
			%>
				</h3>
		
		


		<%
			try {
				
				Class.forName("com.mysql.jdbc.Driver");
				Connection conn = DriverManager.getConnection("jdbc:mysql://cs336group22.c21xmdohhtdp.us-east-2.rds.amazonaws.com:3306/RAILWAY_REGISTRATION_FINAL","username", "password");
				Statement st=conn.createStatement();

				
				PreparedStatement ps = null;

				ResultSet rs = 
                st.executeQuery("select r.destination_stationID, s.stationName,count(*)revenue from Reservation r,Station s where r.destination_stationID=s.stationId group by r.destination_stationID order by revenue desc");


				while (rs.next()) {
		%>
		<tr>
		
			
			<td><%=rs.getString(2)%></td>
			<td><%=rs.getString(3)%></td>
		
			
		</tr>

		<%
			}
				
		%>
	</table>
	<%
		} catch (Exception e) {

			System.out.println(e);
		}
	%>

</body>
</html>