package servlet;

import dao.BookingDAO;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class GetBookedSeatsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        String busIdStr = request.getParameter("busId");
        String date = request.getParameter("date");

        if (busIdStr == null || date == null || date.isEmpty()) {
            response.getWriter().write("{\"bookedSeats\":[]}");
            return;
        }

        try {
            List<Integer> booked = new BookingDAO()
                    .getBookedSeats(Integer.parseInt(busIdStr), date);

            StringBuilder sb = new StringBuilder("{\"bookedSeats\":[");
            for (int i = 0; i < booked.size(); i++) {
                sb.append(booked.get(i));
                if (i < booked.size() - 1) {
                    sb.append(",");
                }
            }
            sb.append("]}");
            response.getWriter().write(sb.toString());

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("{\"bookedSeats\":[]}");
        }
    }
}
