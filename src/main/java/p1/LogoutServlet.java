package p1;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LogoutServlet") // This URL must match the logout links in your JSP files [cite: 1418]
public class LogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L; 

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Step 1: Get the current session, but don't create a new one if it doesn't exist [cite: 1388, 1434]
        HttpSession session = request.getSession(false);
        
        if (session != null) {
            // Step 2: Destroy the session to clear all stored attributes (role, email, etc.) 
            session.invalidate();
        }
        
        // Step 3: Redirect the user back to the login page [cite: 1441, 1517]
        response.sendRedirect("login.html");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Redirect POST requests to doGet for consistent behavior [cite: 1168, 1447]
        doGet(request, response);
    }
}