package bizfolder;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Existing session lena
        HttpSession session =
                request.getSession(false);

        // Session exist karti hai to destroy karo
        if (session != null) {
            session.invalidate();
        }

        // Login page par wapas bhejo
        response.sendRedirect("login.jsp");
    }
}