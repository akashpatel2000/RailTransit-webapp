<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" %>
<%@ page import="java.io.*,java.util.*,java.sql.*"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="app.css">


For dual authentication, please enter your credentials again...

<br>
<br>
<br>
<br>
		<div>
		  <form method = "post" action="welcome.jsp">    
		    <label for="username">Username</label>
		    <input type="text" id="username" name="username" required>
		    
		    <label for="password">Password</label>
		    <input type="password" id="password" name="password" required>
		      
		    <input type="submit" name="click" value="Sign In">
		  </form>
		</div>

</body>
</html>