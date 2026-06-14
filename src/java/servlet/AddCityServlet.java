package servlet;

import dao.CityDAO;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AddCityServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        if (request.getSession().getAttribute("admin") == null) {
            response.sendRedirect("adminlogin.jsp");
            return;
        }
        String name = request.getParameter("cityName");
        if (name != null && !name.trim().isEmpty()) {
            new CityDAO().addCity(name.trim());
        }
        response.sendRedirect("admincities.jsp");
    }
}
