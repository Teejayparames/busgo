<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("adminlogin.jsp"); return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Bus — BusGo Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=DM+Serif+Display&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css"/>
    <style>
        select.input-clean { appearance:none; -webkit-appearance:none;
            background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 24 24' fill='none' stroke='%236b7280' stroke-width='2'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
            background-repeat:no-repeat; background-position:right 0.9rem center; cursor:pointer; }
    </style>
</head>
<body>
<%@ include file="adminnavbar.jsp" %>
<div class="page">
    <div class="container" style="max-width:600px; margin:0 auto; padding:0 1.5rem;">
        <a href="adminbuses.jsp" style="color:var(--muted); text-decoration:none; font-size:0.9rem; display:inline-flex; align-items:center; gap:0.3rem; margin-bottom:1.5rem;">
            <i class="bi bi-arrow-left"></i> Back to Buses
        </a>
        <h1 class="page-title">Add New Bus</h1>
        <p class="page-sub">Fill in the details to add a bus to the system.</p>
        <div class="card-clean">
            <form action="AddBusServletUrl" method="post">
                <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem; margin-bottom:1rem;">
                    <div>
                        <label class="form-label-clean">Bus Name</label>
                        <div class="input-group-icon"><i class="bi bi-bus-front icon"></i>
                            <input type="text" name="busName" class="input-clean" placeholder="e.g. Express King" required>
                        </div>
                    </div>
                    <div>
                        <label class="form-label-clean">Departure Time</label>
                        <div class="input-group-icon"><i class="bi bi-clock icon"></i>
                            <input type="text" name="departureTime" class="input-clean" placeholder="e.g. 06:00 AM" required>
                        </div>
                    </div>
                </div>
                <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem; margin-bottom:1rem;">
                    <div>
                        <label class="form-label-clean">Source City</label>
                        <div class="input-group-icon"><i class="bi bi-geo-alt icon"></i>
                            <select id="srcSelect" name="source" class="input-clean" required>
                                <option value="" disabled selected>Select city</option>
                            </select>
                        </div>
                    </div>
                    <div>
                        <label class="form-label-clean">Destination City</label>
                        <div class="input-group-icon"><i class="bi bi-geo-alt-fill icon"></i>
                            <select id="dstSelect" name="destination" class="input-clean" required>
                                <option value="" disabled selected>Select city</option>
                            </select>
                        </div>
                    </div>
                </div>
                <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem; margin-bottom:1.5rem;">
                    <div>
                        <label class="form-label-clean">Fare (₹)</label>
                        <div class="input-group-icon"><i class="bi bi-currency-rupee icon"></i>
                            <input type="number" name="fare" class="input-clean" placeholder="e.g. 350" min="0" step="0.01" required>
                        </div>
                    </div>
                    <div>
                        <label class="form-label-clean">Total Seats</label>
                        <div class="input-group-icon"><i class="bi bi-people icon"></i>
                            <input type="number" name="seats" class="input-clean" placeholder="e.g. 40" min="1" required>
                        </div>
                    </div>
                </div>
                <div style="display:flex; gap:0.75rem;">
                    <button type="submit" class="btn-primary-clean" style="flex:1; justify-content:center;">
                        <i class="bi bi-plus-circle-fill"></i> Add Bus
                    </button>
                    <a href="adminbuses.jsp" class="btn-primary-clean" style="background:var(--bg); color:var(--text); border:1.5px solid var(--border);">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</div>
<script>
    const ctx = '${pageContext.request.contextPath}';
    fetch(ctx + '/api/cities').then(r => r.json()).then(data => {
        ['srcSelect','dstSelect'].forEach(id => {
            const sel = document.getElementById(id);
            data.cities.forEach(c => {
                const o = document.createElement('option');
                o.value = o.textContent = c;
                sel.appendChild(o);
            });
        });
    });
</script>
</body>
</html>