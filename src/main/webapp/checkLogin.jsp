<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1" %>
<%@ page import="java.sql.*" %>
<link rel="stylesheet" href="app.css">
<%
    String userid = request.getParameter("username");   
    String pwd = request.getParameter("password");
    
    Connection con = new com.railwaysystem.pkg.ApplicationDB().getConnection();
    
    try {
        // Use prepared statements to avoid SQL injection
        PreparedStatement ps1 = con.prepareStatement("SELECT * FROM Customer WHERE username = ? AND password = ?");
        ps1.setString(1, userid);
        ps1.setString(2, pwd);
        ResultSet rs1 = ps1.executeQuery();
        
        if (rs1.next()) {
            session.setAttribute("user", userid);
            response.sendRedirect("customerlogin.jsp");
        } else {
            PreparedStatement ps2 = con.prepareStatement("SELECT * FROM Employee WHERE username = ? AND password = ?");
            ps2.setString(1, userid);
            ps2.setString(2, pwd);
            ResultSet rs2 = ps2.executeQuery();
            
            if (rs2.next()) {
                session.setAttribute("user", userid);
                response.sendRedirect("employeehome.jsp");
            } else {
                PreparedStatement ps3 = con.prepareStatement("SELECT * FROM Admin WHERE username = ? AND password = ?");
                ps3.setString(1, userid);
                ps3.setString(2, pwd);
                ResultSet rs3 = ps3.executeQuery();
                
                if (rs3.next()) {
                    session.setAttribute("user", userid);
                    response.sendRedirect("adminHome.jsp");
                } else {
                    response.sendRedirect("login.jsp?error=invalid");
                }
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("login.jsp?error=invalid");
    } finally {
        try {
            if (con != null) con.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>
