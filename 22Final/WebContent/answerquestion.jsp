<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="java.sql.*,java.util.*"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

<%

String Unique_id = request.getParameter("unique_id");
String employee_ssn = request.getParameter("SSN");
String answer = request.getParameter("answer");

try
{
Class.forName("com.mysql.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://cs336group22.c21xmdohhtdp.us-east-2.rds.amazonaws.com:3306/RAILWAY_REGISTRATION_FINAL","username", "password");
Statement st=con.createStatement();

String sql1 ="Update CustomerService set answers='"+answer+"'Where unique_id='"+Unique_id+"'";
String sql2 ="Update CustomerService set employee_ssn='"+employee_ssn+"'Where unique_id='"+Unique_id+"'";

st.executeUpdate(sql1);
st.executeUpdate(sql2);
out.println("question answered");

}
catch(Exception e)
{
System.out.print(e);
e.printStackTrace();
}


%>

</body>
</html>