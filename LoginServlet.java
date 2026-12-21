package bizfolder;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;


    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {


        // ==========================================
        // GET FORM DATA
        // ==========================================

        String name =
                request.getParameter("name");

        String mobile =
                request.getParameter("mobile");

        String email =
                request.getParameter("email");


        // ==========================================
        // REMOVE EXTRA SPACES
        // ==========================================

        if (name != null) {
            name = name.trim();
        }

        if (mobile != null) {
            mobile = mobile.trim();
        }

        if (email != null) {
            email = email.trim();
        }


        // ==========================================
        // EMPTY VALIDATION
        // ==========================================

        if (
                name == null ||
                        name.isEmpty() ||

                        mobile == null ||
                        mobile.isEmpty() ||

                        email == null ||
                        email.isEmpty()
        ) {

            response.sendRedirect(
                    request.getContextPath()
                            + "/login.jsp?error=empty"
            );

            return;
        }


        // ==========================================
        // MOBILE VALIDATION
        // EXACTLY 10 DIGITS
        // ==========================================

        if (!mobile.matches("[0-9]{10}")) {

            response.sendRedirect(
                    request.getContextPath()
                            + "/login.jsp?error=mobile"
            );

            return;
        }


        // ==========================================
        // INSERT INTO DATABASE
        // ==========================================

        String sql =
                "INSERT INTO `user` "
                        + "(name, mobile, email, login_time) "
                        + "VALUES (?, ?, ?, NOW())";


        try (
                Connection con =
                        DBConnection.getUserConnection();

                PreparedStatement ps =
                        con.prepareStatement(sql)
        ) {


            ps.setString(1, name);

            ps.setString(2, mobile);

            ps.setString(3, email);


            int rows =
                    ps.executeUpdate();


            if (rows > 0) {

                System.out.println(
                        "✅ User data saved successfully"
                );


                // ==================================
                // SESSION
                // ==================================

                HttpSession session =
                        request.getSession();

                session.setAttribute(
                        "userName",
                        name
                );

                session.setAttribute(
                        "userMobile",
                        mobile
                );

                session.setAttribute(
                        "userEmail",
                        email
                );


                // ==================================
                // OPEN BIZFINDER
                // ==================================

                response.sendRedirect(
                        request.getContextPath()
                                + "/bizfinder.jsp"
                );

            } else {

                response.sendRedirect(
                        request.getContextPath()
                                + "/login.jsp?error=save"
                );
            }


        } catch (Exception e) {


            System.out.println();
            System.out.println(
                    "========== DATABASE ERROR =========="
            );

            System.out.println(
                    "Name: " + name
            );

            System.out.println(
                    "Mobile: " + mobile
            );

            System.out.println(
                    "Email: " + email
            );


            e.printStackTrace();


            response.sendRedirect(
                    request.getContextPath()
                            + "/login.jsp?error=database"
            );
        }
    }
}