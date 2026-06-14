<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="model.Bus"%>
<%
    List<Bus> buses = (List<Bus>) session.getAttribute("searchResult");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Available Buses — BusGo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=DM+Serif+Display&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css"/>
</head>
<body>

<!-- Public Navbar -->
<nav class="navbar">
    <div class="container">
        <a class="navbar-brand" href="searchbus.jsp">🚌 Bus<span>Go</span></a>
        <div class="nav-links">
            <% if (session.getAttribute("user") != null) { %>
                <a href="home.jsp"><i class="bi bi-house"></i> Home</a>
                <a href="mybookings.jsp"><i class="bi bi-journal-bookmark"></i> My Bookings</a>
                <a href="LogoutServletUrl" class="btn-logout"><i class="bi bi-box-arrow-right"></i> Logout</a>
            <% } else { %>
                <a href="login.jsp"><i class="bi bi-box-arrow-in-right"></i> Login</a>
                <a href="register.jsp" class="btn-logout"><i class="bi bi-person-plus"></i> Register</a>
            <% } %>
        </div>
    </div>
</nav>

<div class="page">
    <div class="container" style="max-width:900px; margin:0 auto; padding:0 1.5rem;">

        <div class="section-header">
            <div>
                <h1 class="page-title">Available Buses</h1>
                <p class="page-sub" style="margin:0;">
                    <% if (buses != null) { %><%= buses.size() %> bus<%= buses.size() != 1 ? "es" : "" %> found<% } %>
                </p>
            </div>
            <a href="searchbus.jsp" class="btn-primary-clean" style="background:var(--bg); color:var(--text); border:1.5px solid var(--border);">
                <i class="bi bi-arrow-left"></i> New Search
            </a>
        </div>

        <% if (buses != null && !buses.isEmpty()) {
            for (Bus bus : buses) { %>

        <div class="bus-card">
            <div style="min-width:160px;">
                <div class="bus-name"><i class="bi bi-bus-front" style="color:var(--accent)"></i> <%= bus.getBusName() %></div>
                <div class="bus-seats"><i class="bi bi-people"></i> <%= bus.getSeats() %> seats available</div>
            </div>

            <div style="flex:1;">
                <div class="bus-route">
                    <i class="bi bi-geo-alt-fill" style="color:var(--red); font-size:0.9rem;"></i>
                    <span class="city"><%= bus.getSourceCity() %></span>
                    <span class="route-arrow"><i class="bi bi-arrow-right-circle-fill"></i></span>
                    <i class="bi bi-geo-alt-fill" style="color:var(--green); font-size:0.9rem;"></i>
                    <span class="city"><%= bus.getDestinationCity() %></span>
                </div>
            </div>

            <div style="text-align:center; min-width:90px;">
                <div class="bus-time-label">Departure</div>
                <div class="bus-time"><i class="bi bi-clock" style="color:var(--blue); font-size:0.9rem;"></i> <%= bus.getDepartureTime() %></div>
            </div>

            <div style="text-align:center; min-width:100px;">
                <div class="bus-fare-label">Fare</div>
                <div class="bus-fare">₹<%= bus.getFare() %></div>
            </div>

            <div>
                <%-- If logged in, go directly to booking. If not, redirect to login with return URL --%>
                <% if (session.getAttribute("user") != null) { %>
                    <a href="bookticket.jsp?id=<%= bus.getId() %>" class="btn-green">
                        <i class="bi bi-ticket-perforated-fill"></i> Book Now
                    </a>
                <% } else { %>
                    <a href="login.jsp?redirect=bookticket.jsp?id=<%= bus.getId() %>" class="btn-green">
                        <i class="bi bi-ticket-perforated-fill"></i> Book Now
                    </a>
                <% } %>
            </div>
        </div>

        <% } } else { %>
        <div class="empty-state">
            <div class="icon"><i class="bi bi-bus-front"></i></div>
            <h4>No buses found for this route</h4>
            <p style="font-size:0.9rem; margin-bottom:1.5rem;">Try a different source or destination.</p>
            <a href="searchbus.jsp" class="btn-primary-clean">
                <i class="bi bi-search"></i> Search Again
            </a>
        </div>
        <% } %>

    </div>
</div>
</body>
</html>
