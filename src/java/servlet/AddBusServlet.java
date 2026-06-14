package servlet;

import dao.BusDAO;
import model.Bus;
import java.io.PrintWriter;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.annotation.WebServlet;

import java.io.IOException;

//@WebServlet("/AddBusServletUrl")
public class AddBusServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
            PrintWriter out=response.getWriter();
            out.println("servlet Reached");
        String name
                = request.getParameter("busName");

        String source
                = request.getParameter("source");

        String destination
                = request.getParameter("destination");

        String time
                = request.getParameter("departureTime");

        double fare
                = Double.parseDouble(
                        request.getParameter("fare"));

        int seats
                = Integer.parseInt(
                        request.getParameter("seats"));

        Bus bus = new Bus();

        bus.setBusName(name);
        bus.setSourceCity(source);
        bus.setDestinationCity(destination);
        bus.setDepartureTime(time);
        bus.setFare(fare);
        bus.setSeats(seats);

        BusDAO dao = new BusDAO();

        dao.addBus(bus);
        System.out.println(request.getParameter("busName"));
        System.out.println(request.getParameter("source"));
        System.out.println(request.getParameter("destination"));
        response.sendRedirect("viewbus.jsp");
    }
}
