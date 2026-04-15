<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, p1.DBConnection" %>
<%
    if (session.getAttribute("role") == null || !"Admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.html");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 12px; border: 1px solid #ddd; text-align: left; }
        th { background-color: #007bff; color: white; }
        tr:nth-child(even) { background-color: #f2f2f2; }
    </style>
</head>
<body>
    <h2>Admin Dashboard - Staff Monitoring</h2>
    <table>
        <tr>
            <th>Name</th>
            <th>Email</th>
            <th>Salary</th>
            <th>Last Login</th>
            <th>Current Task</th>
        </tr>
        <%
            try (Connection con = DBConnection.getConnection()) {
                // We use MAX() for name, salary, and task to avoid 'only_full_group_by' errors [cite: 984]
                String sql = "SELECT MAX(e.name) as name, e.email, MAX(e.salary) as salary, " +
                             "MAX(a.login_time) as last_login, MAX(p.task_name) as task_name " +
                             "FROM employees e " +
                             "LEFT JOIN attendance a ON e.email = a.employee_email " +
                             "LEFT JOIN progress p ON e.email = p.employee_email " +
                             "WHERE e.role = 'Employee' " +
                             "GROUP BY e.email";
                
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery(sql);
                while(rs.next()) {
                    Timestamp loginTime = rs.getTimestamp("last_login");
                    String task = rs.getString("task_name");
        %>
            <tr>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("email") %></td>
                <td>₹<%= rs.getDouble("salary") %></td>
                <td><%= (loginTime != null) ? loginTime : "Not Logged In" %></td>
                <td><%= (task != null) ? task : "No Active Task" %></td>
            </tr>
        <%      
                }
            } catch(Exception e) { 
                out.println("<tr><td colspan='5'>Error: " + e.getMessage() + "</td></tr>"); 
            }
        %>
    </table>
    <br>
    <a href="LogoutServlet" style="padding: 10px; background: red; color: white; text-decoration: none; border-radius: 5px;">Logout</a>
</body>
</html>