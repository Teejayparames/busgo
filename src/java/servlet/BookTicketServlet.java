package servlet;

import dao.BookingDAO;
import model.Booking;
import model.User;
import jakarta.servlet.http.*;
import java.io.IOException;

public class BookTicketServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Booking booking = new Booking();
        booking.setUserId(user.getId());
        booking.setBusId(Integer.parseInt(request.getParameter("busId")));
        booking.setSeatCount(Integer.parseInt(request.getParameter("seatCount")));
        booking.setTravelDate(request.getParameter("travelDate"));
        booking.setBookedSeats(request.getParameter("bookedSeats")); // "1,3,7"

        new BookingDAO().bookTicket(booking);
        response.sendRedirect("mybookings.jsp");
    }
}
