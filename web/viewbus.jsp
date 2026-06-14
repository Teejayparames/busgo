<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="dao.BusDAO"%>
<%@page import="model.Bus"%>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    BusDAO dao = new BusDAO();
    List<Bus> list = dao.getAllBuses();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Buses — BusGo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=DM+Serif+Display&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css"/>
</head>
<body>
<%@ include file="navbar.jsp" %>

<div class="page">
    <div class="container" style="max-width:1060px; margin:0 auto; padding:0 1.5rem;">

        <div class="section-header">
            <div>
                <h1 class="page-title">Manage Buses</h1>
                <p class="page-sub" style="margin:0;"><%= list.size() %> bus<%= list.size() != 1 ? "es" : "" %> in system</p>
            </div>
            <a href="addbus.jsp" class="btn-accent">
                <i class="bi bi-plus-lg"></i> Add New Bus
            </a>
        </div>

        <div class="card-clean" style="padding:0; overflow:hidden;">
            <table class="table-clean">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Bus Name</th>
                        <th>Route</th>
                        <th>Departure</th>
                        <th>Fare</th>
                        <th>Seats</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <% for (Bus bus : list) { %>
                    <tr>
                        <td style="color:var(--muted); font-size:0.85rem;">#<%= bus.getId() %></td>
                        <td>
                            <span style="font-weight:600; display:flex; align-items:center; gap:0.4rem;">
                                <i class="bi bi-bus-front" style="color:var(--accent)"></i>
                                <%= bus.getBusName() %>
                            </span>
                        </td>
                        <td>
                            <span style="display:flex; align-items:center; gap:0.4rem; font-size:0.9rem;">
                                <i class="bi bi-geo-alt-fill" style="color:var(--red); font-size:0.8rem;"></i>
                                <strong><%= bus.getSourceCity() %></strong>
                                <i class="bi bi-arrow-right" style="color:var(--muted);"></i>
                                <i class="bi bi-geo-alt-fill" style="color:var(--green); font-size:0.8rem;"></i>
                                <strong><%= bus.getDestinationCity() %></strong>
                            </span>
                        </td>
                        <td style="font-weight:600;"><%= bus.getDepartureTime() %></td>
                        <td style="font-weight:700; color:var(--green);">₹<%= bus.getFare() %></td>
                        <td><span class="badge-seats"><i class="bi bi-people"></i> <%= bus.getSeats() %></span></td>
                        <td>
                            <div style="display:flex; gap:0.4rem; flex-wrap:wrap;">
                                <a href="bookticket.jsp?id=<%= bus.getId() %>" class="btn-green" style="padding:0.4rem 0.8rem; font-size:0.8rem;">
                                    <i class="bi bi-ticket-perforated"></i> Book
                                </a>
                                <a href="editbus.jsp?id=<%= bus.getId() %>" class="btn-warning-clean">
                                    <i class="bi bi-pencil"></i> Edit
                                </a>
                                <a href="DeleteBusServletUrl?id=<%= bus.getId() %>" class="btn-danger-clean"
                                   onclick="return confirm('Delete this bus?')">
                                    <i class="bi bi-trash"></i> Delete
                                </a>
                            </div>
                        </td>
                    </tr>
                <% } %>
                <% if (list.isEmpty()) { %>
                    <tr>
                        <td colspan="7">
                            <div class="empty-state" style="padding:2.5rem;">
                                <div class="icon"><i class="bi bi-bus-front"></i></div>
                                <h4>No buses added yet</h4>
                                <a href="addbus.jsp" class="btn-primary-clean" style="margin-top:1rem;">
                                    <i class="bi bi-plus-lg"></i> Add First Bus
                                </a>
                            </div>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>

    </div>
</div>
</body>
</html>
