<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, p1.DBConnection" %>
<%
    String email = (String) session.getAttribute("userEmail");
    if (email == null) { response.sendRedirect("login.html"); return; }
%>
<!DOCTYPE html>
<html>
<head><title>My Dashboard</title></head>
<body>
    <h2>Welcome, <%= session.getAttribute("userName") %></h2>
    <h3>My Task Progress</h3>
    <ul>
        <%
            try (Connection con = DBConnection.getConnection()) {
                PreparedStatement ps = con.prepareStatement("SELECT * FROM progress WHERE employee_email=?");
                ps.setString(1, email);
                ResultSet rs = ps.executeQuery();
                while(rs.next()) {
        %>
            <li><%= rs.getString("task_name") %> - <b><%= rs.getString("status") %></b></li>
        <%      }
            } catch(Exception e) {}
        %>
    </ul>
    <a href="LogoutServlet">Logout</a>
</body>
</html>