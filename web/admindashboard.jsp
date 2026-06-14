<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="dao.BusDAO, dao.BookingDAO, dao.UserDAO, dao.CityDAO, java.sql.ResultSet"%>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("adminlogin.jsp");
        return;
    }
    int busCount = new BusDAO().countAll();
    int bookingCount = new BookingDAO().getTotalBookings();
    int userCount = new UserDAO().countAll();
    int cityCount = new CityDAO().getCityCount();
    ResultSet recent = new BookingDAO().getRecentBookings();
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Dashboard — BusGo Admin</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=DM+Serif+Display&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="css/style.css"/>
    </head>
    <body>
        <%@ include file="adminnavbar.jsp" %>
        <div class="page">
            <div class="container" style="max-width:1100px; margin:0 auto; padding:0 1.5rem;">

                <div style="margin-bottom:2rem;">
                    <h1 class="page-title">Dashboard</h1>
                    <p class="page-sub">Welcome back, <strong><%= session.getAttribute("admin")%></strong></p>
                </div>

                <!-- Stats Grid -->
                <div style="display:grid; grid-template-columns:repeat(4,1fr); gap:1rem; margin-bottom:2rem;">
                    <div class="card-clean" style="text-align:center; padding:1.5rem; border-top:4px solid var(--navy);">
                        <div style="font-size:2rem; font-weight:700; color:var(--navy);"><%= busCount%></div>
                        <div style="font-size:0.85rem; color:var(--muted); margin-top:0.3rem;"><i class="bi bi-bus-front"></i> Total Buses</div>
                        <a href="adminbuses.jsp" style="font-size:0.8rem; color:var(--blue); font-weight:600; text-decoration:none; display:block; margin-top:0.5rem;">Manage →</a>
                    </div>
                    <div class="card-clean" style="text-align:center; padding:1.5rem; border-top:4px solid var(--green);">
                        <div style="font-size:2rem; font-weight:700; color:var(--green);"><%= bookingCount%></div>
                        <div style="font-size:0.85rem; color:var(--muted); margin-top:0.3rem;"><i class="bi bi-ticket-perforated"></i> Total Bookings</div>
                    </div>
                    <div class="card-clean" style="text-align:center; padding:1.5rem; border-top:4px solid var(--blue);">
                        <div style="font-size:2rem; font-weight:700; color:var(--blue);"><%= userCount%></div>
                        <div style="font-size:0.85rem; color:var(--muted); margin-top:0.3rem;"><i class="bi bi-people"></i> Registered Users</div>
                    </div>
                    <div class="card-clean" style="text-align:center; padding:1.5rem; border-top:4px solid var(--accent);">
                        <div style="font-size:2rem; font-weight:700; color:var(--accent);"><%= cityCount%></div>
                        <div style="font-size:0.85rem; color:var(--muted); margin-top:0.3rem;"><i class="bi bi-geo-alt"></i> Cities</div>
                        <a href="admincities.jsp" style="font-size:0.8rem; color:var(--blue); font-weight:600; text-decoration:none; display:block; margin-top:0.5rem;">Manage →</a>
                    </div>
                </div>

                <!-- Quick Actions -->
                <div style="display:flex; gap:0.75rem; margin-bottom:2rem; flex-wrap:wrap;">
                    <a href="addbus.jsp" class="btn-primary-clean"><i class="bi bi-plus-circle-fill"></i> Add New Bus</a>
                    <a href="admincities.jsp" class="btn-primary-clean" style="background:var(--bg); color:var(--text); border:1.5px solid var(--border);"><i class="bi bi-geo-alt-fill"></i> Manage Cities</a>
                    <a href="adminbuses.jsp" class="btn-primary-clean" style="background:var(--bg); color:var(--text); border:1.5px solid var(--border);"><i class="bi bi-list-ul"></i> View All Buses</a>
                </div>

                <!-- Recent Bookings -->
                <h2 class="page-title" style="font-size:1.3rem; margin-bottom:1rem;">Recent Bookings</h2>
                <div class="card-clean" style="padding:0; overflow:hidden;">
                    <table class="table-clean">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>User</th>
                                <th>Bus</th>
                                <th>Route</th>
                                <th>Travel Date</th>
                                <th>Seats</th>
                                <th>Booked On</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                boolean hasRows = false;
                                while (recent != null && recent.next()) {
                                    hasRows = true;
                            %>
                            <tr>
                                <td style="color:var(--muted); font-size:0.85rem;">#<%= recent.getInt("id")%></td>
                                <td><i class="bi bi-person-circle" style="color:var(--blue);"></i> <%= recent.getString("user_name")%></td>
                                <td><strong><%= recent.getString("bus_name")%></strong></td>
                                <td><%= recent.getString("source")%> → <%= recent.getString("destination")%></td>
                                <td style="color:var(--navy); font-weight:600;"><%= recent.getDate("travel_date") != null ? recent.getDate("travel_date") : "—"%></td>
                                <td><span class="badge-seats"><i class="bi bi-people"></i> <%= recent.getInt("seat_count")%></span></td>
                                <td style="color:var(--muted); font-size:0.82rem;"><%= recent.getTimestamp("booking_date")%></td>
                            </tr>
                            <% } %>
                            <% if (!hasRows) { %>
                            <tr><td colspan="7" style="text-align:center; padding:2rem; color:var(--muted);">No bookings yet.</td></tr>
                            <% }%>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </body>
</html>