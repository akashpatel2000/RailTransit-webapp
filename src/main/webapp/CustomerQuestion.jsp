<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>
<%@page import="java.sql.*,java.util.*"%>

<%
String unique_id = request.getParameter("unique_id");
String res_id = request.getParameter("res_id");
String username = request.getParameter("username");
String employee_ssn = request.getParameter("employee_ssn");
String title = request.getParameter("title");
String concerns = request.getParameter("concerns");
String answers = request.getParameter("answers");
String email = request.getParameter("email");
String firstName = request.getParameter("firstName");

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
tr:nth-child(even) {background-color: #f2f2f2;}

tr:hover {background-color: #f5f5f5;}
</style>
</head>
<link href="styles/homepage.css" rel="stylesheet" type="text/css">
<body>
<jsp:include page="UI2.jsp"/>
<h1>View customer questions</h1>
<table border="1">
<tr>
<td>Unique ID </td>
<td>Reservation Number</td>
<td>Username</td>
<td>Employee SSN</td>
<td>Title</td>
<td>Concerns</td>
<td>Answers</td>

<td>Action</td>
</tr>
<%
try{
	Connection conn = new com.railwaysystem.pkg.ApplicationDB().getConnection();
	Statement stmt=conn.createStatement();
	String sql ="select * from CustomerService";
	ResultSet resultSet = stmt.executeQuery(sql);
	while(resultSet.next()){
%>
<tr>
<td><%=resultSet.getString("unique_id") %></td>
<td><%=resultSet.getString("res_id") %></td>
<td><%=resultSet.getString("username") %></td>
<td><%=resultSet.getString("employee_ssn") %></td>
<td><%=resultSet.getString("title") %></td>
<td><%=resultSet.getString("concerns") %></td>
<td><%=resultSet.getString("answers") %></td>

<td><a href="CustomerReplyProcess.jsp?unique_id=<%=resultSet.getString("unique_id")%>">Reply</a>
 
</tr>
<%
}
if (resultSet != null) resultSet.close();
if (stmt != null) stmt.close();
if (conn != null) conn.close();
} catch (Exception e) {
e.printStackTrace();
}
%>
</table>
</body>
</html>