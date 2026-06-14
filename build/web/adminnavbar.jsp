<%@page contentType="text/html" pageEncoding="UTF-8"%>
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=DM+Serif+Display&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/style.css"/>
<nav class="navbar" style="background:var(--navy);">
    <div class="container">
        <a class="navbar-brand" href="admindashboard.jsp" style="color:#fff;">⚙️ BusGo <span style="color:var(--accent);">Admin</span></a>
        <div class="nav-links">
            <a href="admindashboard.jsp"  style="color:rgba(255,255,255,0.8);"><i class="bi bi-speedometer2"></i> Dashboard</a>
            <a href="adminbuses.jsp"      style="color:rgba(255,255,255,0.8);"><i class="bi bi-bus-front"></i> Buses</a>
            <a href="admincities.jsp"     style="color:rgba(255,255,255,0.8);"><i class="bi bi-geo-alt"></i> Cities</a>
            <a href="AdminLogoutServletUrl" class="btn-logout"><i class="bi bi-box-arrow-right"></i> Logout</a>
        </div>
    </div>
</nav>