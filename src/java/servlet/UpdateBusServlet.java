package servlet;

import dao.BusDAO;
import model.Bus;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

//@WebServlet("/UpdateBusServletUrl")
public class UpdateBusServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Bus bus = new Bus();

        bus.setId(
                Integer.parseInt(
                        request.getParameter("id")));

        bus.setBusName(
                request.getParameter("busName"));

        bus.setSourceCity(
                request.getParameter("source"));

        bus.setDestinationCity(
                request.getParameter("destination"));

        bus.setDepartureTime(
                request.getParameter("departureTime"));

        bus.setFare(
                Double.parseDouble(
                        request.getParameter("fare")));

        bus.setSeats(
                Integer.parseInt(
                        request.getParameter("seats")));

        BusDAO dao = new BusDAO();

        dao.updateBus(bus);

        response.sendRedirect("viewbus.jsp");
    }
}
