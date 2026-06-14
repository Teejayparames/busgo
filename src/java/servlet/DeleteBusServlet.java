package servlet;

import dao.BusDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

//@WebServlet("/DeleteBusServletUrl")
public class DeleteBusServlet extends HttpServlet {

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int id =
                Integer.parseInt(
                        request.getParameter("id"));

        BusDAO dao = new BusDAO();

        dao.deleteBus(id);

        response.sendRedirect("viewbus.jsp");
    }
}