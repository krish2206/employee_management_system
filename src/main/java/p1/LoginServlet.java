package p1;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Handles the login form submission
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String pass = request.getParameter("password");
        HttpSession session = request.getSession();

        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement("SELECT * FROM employees WHERE email=? AND password=?");
            ps.setString(1, email);
            ps.setString(2, pass);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                session.setAttribute("userEmail", email);
                session.setAttribute("userName", rs.getString("name"));
                String role = rs.getString("role");
                session.setAttribute("role", role);

                // Record login attendance [cite: 1853-1854]
                PreparedStatement psAttend = con.prepareStatement("INSERT INTO attendance (employee_email) VALUES (?)");
                psAttend.setString(1, email);
                psAttend.executeUpdate();

                if ("Admin".equalsIgnoreCase(role)) response.sendRedirect("AdminDashboard.jsp");
                else response.sendRedirect("EmployeeDashboard.jsp");
            } else {
                response.sendRedirect("login.html?error=1");
            }
        } catch (Exception e) { e.printStackTrace(); }
    }

    // Fix for 405 error: Handles accidental GET requests [cite: 1059]
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("login.html");
    }
}