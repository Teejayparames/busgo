<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="dao.CityDAO, java.sql.ResultSet"%>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("adminlogin.jsp");
        return;
    }
    ResultSet cities = new CityDAO().getAllCitiesWithId();
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Manage Cities — BusGo Admin</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=DM+Serif+Display&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="css/style.css"/>
    </head>
    <body>
        <%@ include file="adminnavbar.jsp" %>
        <div class="page">
            <div class="container" style="max-width:700px; margin:0 auto; padding:0 1.5rem;">

                <h1 class="page-title">Manage Cities</h1>
                <p class="page-sub">Add or remove cities available for bus routes.</p>

                <!-- Add City Form -->
                <div class="card-clean" style="margin-bottom:1.5rem;">
                    <h5 style="font-weight:700; margin-bottom:1rem;"><i class="bi bi-plus-circle"></i> Add New City</h5>
                    <form action="AddCityServletUrl" method="post" style="display:flex; gap:0.75rem; align-items:flex-end;">
                        <div style="flex:1;">
                            <label class="form-label-clean">City Name</label>
                            <div class="input-group-icon">
                                <i class="bi bi-geo-alt icon"></i>
                                <input type="text" name="cityName" class="input-clean" placeholder="e.g. Tirupur" required>
                            </div>
                        </div>
                        <button type="submit" class="btn-primary-clean" style="height:46px;">
                            <i class="bi bi-plus-lg"></i> Add City
                        </button>
                    </form>
                </div>

                <!-- City List -->
                <div class="card-clean" style="padding:0; overflow:hidden;">
                    <table class="table-clean">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>City Name</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                boolean hasRows = false;
                                while (cities != null && cities.next()) {
                                    hasRows = true;
                            %>
                            <tr>
                                <td style="color:var(--muted); font-size:0.85rem;"><%= cities.getInt("id")%></td>
                                <td><i class="bi bi-geo-alt-fill" style="color:var(--red);"></i> <strong><%= cities.getString("name")%></strong></td>
                                <td>
                                    <a href="DeleteCityServletUrl?id=<%= cities.getInt("id")%>"
                                       class="btn-danger-clean" style="font-size:0.8rem;"
                                       onclick="return confirm('Delete this city? Make sure no buses use this city.')">
                                        <i class="bi bi-trash"></i> Delete
                                    </a>
                                </td>
                            </tr>
                            <% } %>
                            <% if (!hasRows) { %>
                            <tr><td colspan="3" style="text-align:center; padding:2rem; color:var(--muted);">No cities found.</td></tr>
                            <% }%>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </body>
</html>