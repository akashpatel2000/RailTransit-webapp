<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1" %>
<%@ page import="javax.servlet.http.*,javax.servlet.*"%>
<% session.removeAttribute("employeeUser"); // every Log out link leads here %>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="app.css">
<title>RailTransit</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<link rel="stylesheet" href="styles/homepage.css">
</head>
<body>
<div class="card">
    <h1>RailTransit</h1>
    <p>Book your New Jersey train tickets with ease and convenience</p>
    
    <br>
	<form method="POST" action="login.jsp">
		<input type="submit" value="Log in" />
	</form>
<br>

New Customer? register here...

<br>

	<form method="POST" action="sign_up_in.jsp">
		<input type="submit" value="createaccount" />
	</form>
    
    <br><br>
    <p><strong>Demo accounts:</strong></p>
    <ul>
        <li>Customer: user5 / pass5</li>
        <li>Employee: empuser / emppass</li>
        <li>Admin: adminuser / adminpass</li>
    </ul>
</div>
</body>
</html>