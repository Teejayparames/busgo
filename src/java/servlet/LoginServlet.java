package servlet;

import dao.UserDAO;
import model.User;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

//@WebServlet("/LoginServletUrl")
public class LoginServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        String email    = request.getParameter("email");
        String password = request.getParameter("password");
        String redirect = request.getParameter("redirect");

        // Default landing page after login
        if (redirect == null || redirect.trim().isEmpty()) {
            redirect = "home.jsp";
        }

        UserDAO dao = new UserDAO();
        User user = dao.loginUser(email, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            response.sendRedirect(redirect);   // ← goes to bookticket or home
        } else {
            response.sendRedirect("login.jsp?error=1&redirect=" + redirect);
        }
    }
}
