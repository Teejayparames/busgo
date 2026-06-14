package servlet;

import dao.CityDAO;
import jakarta.servlet.http.*;
import java.io.IOException;

public class DeleteCityServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        if (request.getSession().getAttribute("admin") == null) {
            response.sendRedirect("adminlogin.jsp"); return;
        }
        new CityDAO().deleteCity(Integer.parseInt(request.getParameter("id")));
        response.sendRedirect("admincities.jsp");
    }
}