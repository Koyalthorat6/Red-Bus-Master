package util;

import java.sql.*;

public class DBConnection {
    private static String url = "jdbc:mysql://localhost:3306/redbus_master";
    private static String username = "root";
    private static String password = "9112676366";

    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(url, username, password);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}