package servlet;

import dao.CityDAO;
import jakarta.servlet.http.*;
import java.io.*;
import java.util.List;

public class CityServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.setHeader("Access-Control-Allow-Origin", "*");

        List<String> cities = new CityDAO().getAllCities();
        StringBuilder sb = new StringBuilder("{\"cities\":[");
        for (int i = 0; i < cities.size(); i++) {
            sb.append("\"")
                    .append(cities.get(i).replace("\"", "\\\""))
                    .append("\"");
            if (i < cities.size() - 1) {
                sb.append(",");
            }
        }
        sb.append("]}");

        response.getWriter().write(sb.toString());
    }
}
