
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1" %>
<%@ page
	import="java.io.*,java.util.*,java.sql.*,java.time.format.DateTimeFormatter,java.time.LocalDateTime, java.text.SimpleDateFormat, java.util.Date, java.util.Calendar, java.text.ParseException"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*"%>
<!DOCTYPE html>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<link rel="stylesheet" href="styles/homepage.css">

<!DOCTYPE html>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<link rel="stylesheet" href="styles/homepage.css">
<%
    String userid = request.getParameter("username");   
    String pwd = request.getParameter("password");
    Class.forName("com.mysql.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://cs336group22.c21xmdohhtdp.us-east-2.rds.amazonaws.com:3306/RAILWAY_REGISTRATION_FINAL","username", "password");
    Statement st = con.createStatement();
    ResultSet rs;
    rs = st.executeQuery("select * from Customer where username='" + userid + "' and password='" + pwd + "'");
    Statement st2 = con.createStatement();
    ResultSet rs2;
    rs2 = st2.executeQuery("select * from Employee where username='" + userid +"'" + "and password= '" + pwd + "'");
    Statement st3 = con.createStatement();
    ResultSet rs3;
    rs3 = st3.executeQuery("select * from Admin where Username='" + userid +"' and Password='" + pwd + "'");
    if (rs.next()) {
        session.setAttribute("user", userid); // the username will be stored in the session
        out.println("welcome " + userid);
               
       /* out.println("<a href='logout.jsp'>Log out</a>"); */
        response.sendRedirect("customerlogin.jsp");
    } 

    else if (rs2.next()) {
        session.setAttribute("user", userid); // the username will be stored in the session
        
        out.print("WELCOME "+ rs2.getString("username"));
		 // take care of duplicates while entering
		
		%> 
		 <div class="navbar">
			 <a href="AddResProcess.jsp">Home</a>
			 <div class="dropdown">
				 <button class="dropbtn">Reservations
					 <i class="fa fa-caret-down"></i>
				 </button>
				 <div class="dropdown-content">
					 <a href="AddResform.html">Add Reservations</a>
					 <a href="AddResProcess.jsp">View Reservations</a>
					 <a href="AddResProcess.jsp">Update/Delete Reservations</a>
				 </div>
			 </div>
			<div class="dropdown">
				 <button class="dropbtn">Train Schedules
					 <i class="fa fa-caret-down"></i>
				 </button>
				 <div class="dropdown-content">
					 <a href="addtrainschedule.html">Add Train Schedules</a>
					 <a href="ViewTrainSchedule.jsp">View Train Schedules</a>
					 <a href="editreservation.html">Update Train Schedules</a>
					 <a href="deletetrainschedule.html">Delete Train Schedules</a>
				 </div>
			 </div>
			 <div class="dropdown">
				 <button class="dropbtn">Search
					 <i class="fa fa-caret-down"></i>
				 </button>
				 <div class="dropdown-content">
					 <a href="listproduceorigin.html"> Train Schedule - By Origin/Destination</a>
					 <a href="listtrainschedule.html">Train Schedule - By Station</a>
					 <a href="Customerlist.html">Customer List</a>

				 </div>
			 </div>
			 <a href="CustomerQuestion.jsp">Customer Reply</a>
		 </div> 
		 
		 <a href="index.jsp">Log out</a>
		 
		 
		 <%
	                       
      
    }

    else if (rs3.next()) {
        session.setAttribute("user", userid); // the username will be stored in the session
        out.println("welcome " + userid);
               
       /* out.println("<a href='logout.jsp'>Log out</a>"); */
        response.sendRedirect("adminHome.jsp");
    }
    
    
    else {
        out.println("Invalid password <a href='login.jsp'>try again</a>");
    }
%>