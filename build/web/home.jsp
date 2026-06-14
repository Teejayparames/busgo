<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.User"%>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    User user = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Home — BusGo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=DM+Serif+Display&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css"/>
</head>
<body>
<%@ include file="navbar.jsp" %>

<div class="page">
    <div class="container" style="max-width:900px; margin:0 auto; padding:0 1.5rem;">

        <!-- Hero -->
        <div class="hero-section">
            <div class="hero-badge">Welcome back</div>
            <h1>Hello, <%= user.getName() %> 👋</h1>
            <p>Ready to plan your next journey? Search available buses and book your seat.</p>

            <div style="margin-top:2rem; display:flex; gap:1rem; flex-wrap:wrap; position:relative;">
                <a href="searchbus.jsp" class="btn-accent" style="font-size:1rem; padding:0.85rem 1.75rem;">
                    <i class="bi bi-search"></i> Search Buses
                </a>
                <a href="mybookings.jsp" class="btn-primary-clean" style="font-size:1rem; padding:0.85rem 1.75rem; background:rgba(255,255,255,0.15); border:1.5px solid rgba(255,255,255,0.3);">
                    <i class="bi bi-journal-bookmark"></i> My Bookings
                </a>
            </div>

            <div class="stat-grid" style="position:relative;">
                <div class="stat-box">
                    <h3>120+</h3>
                    <p>Buses Available</p>
                </div>
                <div class="stat-box">
                    <h3>5,000+</h3>
                    <p>Happy Travelers</p>
                </div>
                <div class="stat-box">
                    <h3>24/7</h3>
                    <p>Customer Support</p>
                </div>
            </div>
        </div>

        <!-- Quick Actions -->
        <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem;">
            <div class="card-clean" style="display:flex; align-items:center; gap:1.25rem;">
                <div style="width:52px; height:52px; background:var(--accent-light); border-radius:12px; display:flex; align-items:center; justify-content:center; font-size:1.5rem; flex-shrink:0;">🔍</div>
                <div>
                    <div style="font-weight:600; margin-bottom:0.2rem;">Find Your Bus</div>
                    <div style="font-size:0.85rem; color:var(--muted);">Search by route and departure</div>
                    <a href="searchbus.jsp" style="font-size:0.85rem; color:var(--blue); font-weight:600; text-decoration:none;">Search now →</a>
                </div>
            </div>
            <div class="card-clean" style="display:flex; align-items:center; gap:1.25rem;">
                <div style="width:52px; height:52px; background:var(--green-light); border-radius:12px; display:flex; align-items:center; justify-content:center; font-size:1.5rem; flex-shrink:0;">🎫</div>
                <div>
                    <div style="font-weight:600; margin-bottom:0.2rem;">My Bookings</div>
                    <div style="font-size:0.85rem; color:var(--muted);">View and manage your tickets</div>
                    <a href="mybookings.jsp" style="font-size:0.85rem; color:var(--blue); font-weight:600; text-decoration:none;">View tickets →</a>
                </div>
            </div>
        </div>

    </div>
</div>
</body>
</html>
