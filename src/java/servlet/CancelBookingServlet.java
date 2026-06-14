package servlet;

import dao.BookingDAO;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

//@WebServlet("/CancelBookingServletUrl")
public class CancelBookingServlet
        extends HttpServlet {

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int bookingId
                = Integer.parseInt(
                        request.getParameter("id"));

        BookingDAO dao
                = new BookingDAO();

        dao.cancelBooking(bookingId);

        response.sendRedirect(
                "mybookings.jsp");
    }
}
