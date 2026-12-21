package bizfolder;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

public class ViewBusinesses {

    public static void main(String[] args) {

        // Shop database: local_biz_db
        try (
                Connection con = DBConnection.getShopConnection()
        ) {

            if (con == null) {
                System.out.println(
                        "Shop Database Connection Failed!"
                );
                return;
            }

            System.out.println(
                    "Shop Database Connected Successfully!"
            );

            String query = "SELECT * FROM shops";

            try (
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery(query)
            ) {

                System.out.println();
                System.out.println("===== SHOP LIST =====");

                boolean dataFound = false;

                while (rs.next()) {

                    dataFound = true;

                    System.out.println(
                            "ID: " + rs.getInt("id")
                    );

                    System.out.println(
                            "Shop Name: "
                                    + rs.getString("shop_name")
                    );

                    System.out.println(
                            "Category: "
                                    + rs.getString("category")
                    );

                    System.out.println(
                            "Rating: "
                                    + rs.getDouble("rating")
                    );

                    System.out.println(
                            "Address: "
                                    + rs.getString("address")
                    );

                    System.out.println(
                            "Open Time: "
                                    + rs.getString("open_time")
                    );

                    System.out.println(
                            "Close Time: "
                                    + rs.getString("close_time")
                    );

                    System.out.println(
                            "Created At: "
                                    + rs.getString("created_at")
                    );

                    System.out.println(
                            "---------------------------"
                    );
                }

                if (!dataFound) {

                    System.out.println(
                            "No shop data found in shops table."
                    );
                }
            }

        } catch (Exception e) {

            System.out.println(
                    "Error while fetching shop data:"
            );

            e.printStackTrace();
        }
    }
}