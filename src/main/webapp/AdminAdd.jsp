
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>
<%@page import="java.sql.*,java.util.*"%>

<link rel="stylesheet" href="app.css">
<%
String firstName = request.getParameter("firstName");
String lastName = request.getParameter("lastName");
String SSN = request.getParameter("SSN");
String username = request.getParameter("username");
String password = request.getParameter("password");
try
{

Connection conn = new com.railwaysystem.pkg.ApplicationDB().getConnection();
Statement st=conn.createStatement();

int i=st.executeUpdate("insert into Employee(firstName,lastName,SSN,username,password)values('"+firstName+"','"+lastName+"','"+SSN+"','"+username+"','"+password+"')");
out.println("insert succeed");
}
catch(Exception e)
{
System.out.print(e);
e.printStackTrace();
}
%>