<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@ page import="javax.mail.MessagingException"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1" %>
<%@ page import="java.io.* ,java.util.*,java.sql.*"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*"%>

<link rel="stylesheet" href="app.css">
<!DOCTYPE html>
<html>

 <form method="post" action="answerquestion.jsp">
Unique ID:<br>
<input type="text" name="unique_id">
<br>

Answer:<br>
<input type="text" name="answer">
<br>
Employee SSN: <br>
<input type="text" name="SSN">
<br>

<input type="submit" value="submit">
</form>
</div>



</body>
</html>
