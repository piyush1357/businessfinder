package bizfolder;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AdminDashboard")
public class AdminDashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int totalLogins = 0;
        int totalUsers = 0;

        List<Map<String, Object>> userList = new ArrayList<>();

        try (Connection con = DBConnection.getUserConnection()) {

            // ======================================
            // 1. TOTAL LOGIN COUNT
            // ======================================
            String totalLoginSql =
                    "SELECT COUNT(*) AS total FROM `user`";

            PreparedStatement ps1 =
                    con.prepareStatement(totalLoginSql);

            ResultSet rs1 = ps1.executeQuery();

            if (rs1.next()) {
                totalLogins = rs1.getInt("total");
            }


            // ======================================
            // 2. TOTAL UNIQUE USERS
            // ======================================
            String totalUserSql =
                    "SELECT COUNT(DISTINCT email) AS total FROM `user`";

            PreparedStatement ps2 =
                    con.prepareStatement(totalUserSql);

            ResultSet rs2 = ps2.executeQuery();

            if (rs2.next()) {
                totalUsers = rs2.getInt("total");
            }


            // ======================================
            // 3. USER WISE LOGIN COUNT
            // ======================================
            String userSql =
                    "SELECT " +
                            "MAX(id) AS id, " +
                            "MAX(name) AS name, " +
                            "MAX(mobile) AS mobile, " +
                            "email, " +
                            "COUNT(*) AS login_count, " +
                            "MAX(login_time) AS last_login " +
                            "FROM `user` " +
                            "GROUP BY email " +
                            "ORDER BY last_login DESC";

            PreparedStatement ps3 =
                    con.prepareStatement(userSql);

            ResultSet rs3 = ps3.executeQuery();

            while (rs3.next()) {

                Map<String, Object> user = new HashMap<>();

                user.put("id",
                        rs3.getInt("id"));

                user.put("name",
                        rs3.getString("name"));

                user.put("mobile",
                        rs3.getString("mobile"));

                user.put("email",
                        rs3.getString("email"));

                user.put("loginCount",
                        rs3.getInt("login_count"));

                user.put("lastLogin",
                        rs3.getTimestamp("last_login"));

                userList.add(user);
            }


            // Send data to JSP
            request.setAttribute(
                    "totalLogins",
                    totalLogins
            );

            request.setAttribute(
                    "totalUsers",
                    totalUsers
            );

            request.setAttribute(
                    "userList",
                    userList
            );

            request
                    .getRequestDispatcher(
                            "/admin_dashboard.jsp"
                    )
                    .forward(request, response);


        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType(
                    "text/html;charset=UTF-8"
            );

            response.getWriter().println(
                    "<h2>Database Error</h2>"
                            + "<p>" + e.getMessage() + "</p>"
            );
        }
    }
}