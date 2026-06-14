package servlet;

import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import util.DBConnection;

public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            PreparedStatement ps = DBConnection.getConnection()
                    .prepareStatement("SELECT * FROM admin_user WHERE username=? AND password=?");
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                request.getSession().setAttribute("admin", rs.getString("username"));
                response.sendRedirect("admindashboard.jsp");
            } else {
                response.sendRedirect("adminlogin.jsp?error=1");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminlogin.jsp?error=1");
        }
    }
}
