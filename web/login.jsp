<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String redirect = request.getParameter("redirect");
    if (redirect == null)
        redirect = "home.jsp";
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Login — BusGo</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=DM+Serif+Display&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="css/style.css"/>
    </head>
    <body>
        <div class="auth-wrapper">
            <div class="auth-card">
                <div class="auth-logo">🚌 Bus<span>Go</span></div>
                <p class="auth-sub">Sign in to continue booking</p>

                <% if (request.getParameter("error") != null) { %>
                <div class="alert-clean alert-danger">
                    <i class="bi bi-exclamation-circle-fill"></i> Invalid email or password.
                </div>
                <% }%>

                <form action="LoginServletUrl" method="post">
                    <!-- Pass redirect destination through the form -->
                    <input type="hidden" name="redirect" value="<%= redirect%>">

                    <div class="form-field">
                        <label class="form-label-clean">Email Address</label>
                        <div class="input-group-icon">
                            <i class="bi bi-envelope icon"></i>
                            <input type="email" name="email" class="input-clean" placeholder="you@example.com" required>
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
                        <i class="bi bi-box-arrow-in-right"></i> Sign In
                    </button>
                </form>

                <hr class="divider">
                <p class="auth-link">New here? <a href="register.jsp">Create an account</a></p>
            </div>
        </div>
    </body>
</html>
