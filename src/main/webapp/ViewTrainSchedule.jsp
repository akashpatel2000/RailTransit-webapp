<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>
<%@page import="java.sql.*,java.util.*"%>

<%
String transit_line_name = request.getParameter("transit_line_name");
String trainId = request.getParameter("trainId");
String routeId = request.getParameter("routeId");
String station_arrival_time = request.getParameter("station_arrival_time");
String station_departure_time = request.getParameter("station_departure_time");
String stationId = request.getParameter("stationId");
String available_seats = request.getParameter("available_seats");
if (transit_line_name != null && trainId != null && routeId != null && station_arrival_time != null && station_departure_time != null && stationId != null && available_seats != null) {
    try {
        Connection conn = new com.railwaysystem.pkg.ApplicationDB().getConnection();
        Statement st = conn.createStatement();
        int i = st.executeUpdate("insert into Train_Schedule(transit_line_name,trainId,routeId,station_arrival_time,station_departure_time,stationId,available_seats)values('"+transit_line_name+"','"+trainId+"','"+routeId+"','"+station_arrival_time+"','"+station_departure_time+"','"+stationId+"','"+available_seats+"')");
        out.println("Data is successfully inserted!");
        st.close();
        conn.close();
    } catch(Exception e) {
        System.out.print(e);
        e.printStackTrace();
    }
}
%>

<html>
<head>
<link rel="stylesheet" href="app.css">
<style>
table, td, th {  
  border: 1px solid #ddd;
  text-align: left;
}

table {
  border-collapse: collapse;
  width: 100%;
  table-layout: auto;
}

th,td {
  padding: 15px;
}
tr:nth-child(even) {background-color: #5e2278;}

tr:hover {background-color: #f5f5f5;}
</style>
</head>
<link href="styles/homepage.css" rel="stylesheet" type="text/css">
<body>
<jsp:include page="UI2.jsp"/>
<h1>View All Train Schedule</h1>
<table border="1">
<tr>
<td>transit_line_name </td>
<td>trainId</td>
<td>routeId</td>
<td>station_arrival_time</td>
<td>station_departure_time</td>
<td>stationId</td>
<td>available_seats</td>
</tr>
<%
try{
	Connection conn = new com.railwaysystem.pkg.ApplicationDB().getConnection();
	Statement statement = conn.createStatement();
	String sql ="select * from Train_Schedule";
	ResultSet resultSet = statement.executeQuery(sql);
	while(resultSet.next()){
%>
<tr>
<td><%=resultSet.getString("transit_line_name") %></td>
<td><%=resultSet.getString("trainId") %></td>
<td><%=resultSet.getString("routeId") %></td>
<td><%=resultSet.getString("station_arrival_time") %></td>
<td><%=resultSet.getString("station_departure_time") %></td>
<td><%=resultSet.getString("stationId") %></td>
<td><%=resultSet.getString("available_seats") %></td>
 
</tr>
<%
}
if (resultSet != null) resultSet.close();
if (statement != null) statement.close();
if (conn != null) conn.close();
} catch (Exception e) {
e.printStackTrace();
}
%>
</table>
</body>
</html>