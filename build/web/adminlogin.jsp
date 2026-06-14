<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("admin") != null) {
        response.sendRedirect("admindashboard.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Admin Login — BusGo</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=DM+Serif+Display&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="css/style.css"/>
    </head>
    <body>
        <div class="auth-wrapper">
            <div class="auth-card">
                <div class="auth-logo" style="font-size:1rem; margin-bottom:0.25rem; opacity:0.6; font-weight:500;">ADMIN PANEL</div>
                <div class="auth-logo">⚙️ Bus<span>Go</span></div>
                <p class="auth-sub">Sign in to manage the system</p>

                <% if (request.getParameter("error") != null) { %>
                <div class="alert-clean alert-danger">
                    <i class="bi bi-exclamation-circle-fill"></i> Invalid username or password.
                </div>
                <% }%>

                <form action="AdminLoginServletUrl" method="post">
                    <div class="form-field">
                        <label class="form-label-clean">Username</label>
                        <div class="input-group-icon">
                            <i class="bi bi-person icon"></i>
                            <input type="text" name="username" class="input-clean" placeholder="admin" required>
                        </div>
                    </div>
                    <div class="form-field">
                        <label class="form-label-clean">Password</label>
                        <div class="input-group-icon">
                            <i class="bi bi-lock icon"></i>
                            <input type="password" name="password" class="input-clean" placeholder="••••••••" required>
                        </div>
                    </div>
                    <button type="submit" class="btn-primary-clean" style="width:100%; justify-content:center; margin-top:0.5rem;">
                        <i class="bi bi-shield-lock"></i> Sign In as Admin
                    </button>
                </form>
                <hr class="divider">
                <p class="auth-link"><a href="login.jsp">← Back to user login</a></p>
            </div>
        </div>
    </body>
</html>