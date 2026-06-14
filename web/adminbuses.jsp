<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="dao.BusDAO, model.Bus, java.util.List"%>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("adminlogin.jsp");
        return;
    }
    List<Bus> buses = new BusDAO().getAllBuses();
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Manage Buses — BusGo Admin</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=DM+Serif+Display&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="css/style.css"/>
    </head>
    <body>
        <%@ include file="adminnavbar.jsp" %>
        <div class="page">
            <div class="container" style="max-width:1100px; margin:0 auto; padding:0 1.5rem;">

                <div class="section-header">
                    <div>
                        <h1 class="page-title">Manage Buses</h1>
                        <p class="page-sub" style="margin:0;"><%= buses.size()%> buses in the system</p>
                    </div>
                    <a href="addbus.jsp" class="btn-primary-clean"><i class="bi bi-plus-circle-fill"></i> Add Bus</a>
                </div>

                <div class="card-clean" style="padding:0; overflow:hidden;">
                    <table class="table-clean">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Bus Name</th>
                                <th>Route</th>
                                <th>Departure</th>
                                <th>Fare</th>
                                <th>Seats</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (buses.isEmpty()) { %>
                            <tr><td colspan="7" style="text-align:center; padding:2rem; color:var(--muted);">No buses found. <a href="addbus.jsp">Add one now →</a></td></tr>
                            <% } %>
                            <% for (Bus b : buses) {%>
                            <tr>
                                <td style="color:var(--muted); font-size:0.85rem;"><%= b.getId()%></td>
                                <td><strong><i class="bi bi-bus-front" style="color:var(--accent)"></i> <%= b.getBusName()%></strong></td>
                                <td>
                                    <span style="display:flex; align-items:center; gap:0.4rem; font-size:0.9rem;">
                                        <i class="bi bi-geo-alt-fill" style="color:var(--red); font-size:0.8rem;"></i>
                                        <strong><%= b.getSourceCity()%></strong>
                                        <i class="bi bi-arrow-right" style="color:var(--muted);"></i>
                                        <i class="bi bi-geo-alt-fill" style="color:var(--green); font-size:0.8rem;"></i>
                                        <strong><%= b.getDestinationCity()%></strong>
                                    </span>
                                </td>
                                <td><i class="bi bi-clock" style="color:var(--blue);"></i> <%= b.getDepartureTime()%></td>
                                <td><strong style="color:var(--navy);">₹<%= b.getFare()%></strong></td>
                                <td><span class="badge-seats"><i class="bi bi-people"></i> <%= b.getSeats()%></span></td>
                                <td style="display:flex; gap:0.5rem; flex-wrap:wrap;">
                                    <a href="editbus.jsp?id=<%= b.getId()%>" class="btn-primary-clean" style="font-size:0.8rem; padding:0.4rem 0.75rem;">
                                        <i class="bi bi-pencil"></i> Edit
                                    </a>
                                    <a href="DeleteBusServletUrl?id=<%= b.getId()%>" class="btn-danger-clean" style="font-size:0.8rem;"
                                       onclick="return confirm('Delete <%= b.getBusName()%>?')">
                                        <i class="bi bi-trash"></i> Delete
                                    </a>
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