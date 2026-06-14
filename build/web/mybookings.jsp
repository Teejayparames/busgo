<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, dao.BookingDAO, model.User"%>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    User user = (User) session.getAttribute("user");
    ResultSet rs = new BookingDAO().getBookingsByUser(user.getId());
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>My Bookings — BusGo</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=DM+Serif+Display&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="css/style.css"/>
    </head>
    <body>
        <%@ include file="navbar.jsp" %>
        <div class="page">
            <div class="container" style="max-width:1000px; margin:0 auto; padding:0 1.5rem;">

                <div class="section-header">
                    <div>
                        <h1 class="page-title">My Bookings</h1>
                        <p class="page-sub" style="margin:0;">All your ticket history in one place.</p>
                    </div>
                    <a href="searchbus.jsp" class="btn-accent"><i class="bi bi-plus-lg"></i> Book New Ticket</a>
                </div>

                <div class="card-clean" style="padding:0; overflow:hidden;">
                    <table class="table-clean">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Bus</th>
                                <th>Route</th>
                                <th>Travel Date</th>
                                <th>Seats</th>
                                <th>Booked On</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                boolean hasRows = false;
                                while (rs != null && rs.next()) {
                                    hasRows = true;
                                    String seats = rs.getString("booked_seats");
                                    String seatDisplay = (seats != null && !seats.isEmpty()) ? seats : "—";
                            %>
                            <tr>
                                <td style="color:var(--muted); font-size:0.85rem;">#<%= rs.getInt("id")%></td>
                                <td><span style="font-weight:600;"><i class="bi bi-bus-front" style="color:var(--accent)"></i> <%= rs.getString("bus_name")%></span></td>
                                <td>
                                    <span style="display:flex; align-items:center; gap:0.4rem; font-size:0.9rem;">
                                        <i class="bi bi-geo-alt-fill" style="color:var(--red); font-size:0.8rem;"></i>
                                        <strong><%= rs.getString("source")%></strong>
                                        <i class="bi bi-arrow-right" style="color:var(--muted);"></i>
                                        <i class="bi bi-geo-alt-fill" style="color:var(--green); font-size:0.8rem;"></i>
                                        <strong><%= rs.getString("destination")%></strong>
                                    </span>
                                </td>
                                <td>
                                    <span style="font-weight:600; color:var(--navy);">
                                        <i class="bi bi-calendar-check"></i>
                                        <%= rs.getDate("travel_date") != null ? rs.getDate("travel_date").toString() : "—"%>
                                    </span>
                                </td>
                                <td>
                                    <span class="badge-seats"><i class="bi bi-people"></i> <%= rs.getInt("seat_count")%></span>
                                    <div style="font-size:0.75rem; color:var(--muted); margin-top:2px;">Seats: <%= seatDisplay%></div>
                                </td>
                                <td style="color:var(--muted); font-size:0.82rem;"><%= rs.getTimestamp("booking_date")%></td>
                                <td>
                                    <a href="CancelBookingServletUrl?id=<%= rs.getInt("id")%>"
                                       class="btn-danger-clean"
                                       onclick="return confirm('Cancel this booking?')">
                                        <i class="bi bi-x-circle"></i> Cancel
                                    </a>
                                </td>
                            </tr>
                            <% } %>
                            <% if (!hasRows) { %>
                            <tr>
                                <td colspan="7">
                                    <div class="empty-state" style="padding:2.5rem;">
                                        <div class="icon"><i class="bi bi-journal-x"></i></div>
                                        <h4>No bookings yet</h4>
                                        <p style="font-size:0.9rem; margin-bottom:1.25rem;">Start your journey by searching for a bus.</p>
                                        <a href="searchbus.jsp" class="btn-primary-clean"><i class="bi bi-search"></i> Search Buses</a>
                                    </div>
                                </td>
                            </tr>
                            <% }%>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </body>
</html>