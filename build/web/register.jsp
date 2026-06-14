<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register — BusGo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=DM+Serif+Display&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css"/>
</head>
<body>
<div class="auth-wrapper">
    <div class="auth-card">
        <div class="auth-logo">🚌 Bus<span>Go</span></div>
        <p class="auth-sub">Create your free account</p>

        <form action="RegisterServletUrl" method="post">
            <div class="form-field">
                <label class="form-label-clean">Full Name</label>
                <div class="input-group-icon">
                    <i class="bi bi-person icon"></i>
                    <input type="text" name="name" class="input-clean" placeholder="John Doe" required>
                </div>
            </div>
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
                    <input type="password" name="password" class="input-clean" placeholder="Create a password" required>
                </div>
            </div>
            <button type="submit" class="btn-primary-clean" style="width:100%;justify-content:center;margin-top:0.5rem;">
                <i class="bi bi-person-check"></i> Create Account
            </button>
        </form>

        <hr class="divider">
        <p class="auth-link">Already have an account? <a href="login.jsp">Sign in</a></p>
    </div>
</div>
</body>
</html>
