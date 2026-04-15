package p1;
import java.sql.*;

public class DBConnection {
    public static Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        // Update "your_password" to your actual MySQL password
        return DriverManager.getConnection("jdbc:mysql://localhost:3306/ems_db", "root", "admin123");
    }
}