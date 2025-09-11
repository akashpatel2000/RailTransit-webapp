
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>
<%@page import="java.sql.*,java.util.*"%>

<%
String firstName = request.getParameter("firstName");
String lastName = request.getParameter("lastName");
String SSN = request.getParameter("SSN");
String username = request.getParameter("username");
String password = request.getParameter("password");
try
{
Class.forName("com.mysql.jdbc.Driver");
Connection conn = DriverManager.getConnection("jdbc:mysql://cs336group22.c21xmdohhtdp.us-east-2.rds.amazonaws.com:3306/RAILWAY_REGISTRATION_FINAL","username", "password");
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