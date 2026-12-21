package bizfolder;

import java.sql.Connection;
import java.sql.DriverManager;

public class Main {

    public static Connection getConnection() {

        Connection con = null;

        try {
            // MySQL Driver Load
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Database Connection
            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/bizfinder",
                    "root",
                    ""
            );

            System.out.println("Database Connected Successfully!");

        } catch (Exception e) {
            System.out.println("Connection Error");
            e.printStackTrace();
        }

        return con;
    }

    public static void main(String[] args) {
        getConnection();
    }
}