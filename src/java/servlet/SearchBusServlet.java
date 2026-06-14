package servlet;

import dao.BusDAO;
import model.Bus;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

//@WebServlet("/SearchBusServletUrl")
public class SearchBusServlet
        extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        String source =
                request.getParameter("source");

        String destination =
                request.getParameter("destination");

        BusDAO dao =
                new BusDAO();

        List<Bus> buses =
                dao.searchBus(
                        source,
                        destination);

        request.getSession()
                .setAttribute(
                        "searchResult",
                        buses);

        response.sendRedirect(
                "searchresult.jsp");
    }
}