<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login — Gym Management System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="login-page">
    <div class="login-card">
        <div class="login-logo">
            <div class="logo-icon">🏋️</div>
            <h1>GymPro</h1>
            <p>Management System</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
        <% } %>

        <form method="post" action="${pageContext.request.contextPath}/login">
            <div class="form-group" style="margin-bottom:16px;">
                <label>Username</label>
                <input type="text" name="username" placeholder="Enter your username"
                       value="${param.username}" required autofocus>
            </div>
            <div class="form-group" style="margin-bottom:24px;">
                <label>Password</label>
                <input type="password" name="password" placeholder="Enter your password" required>
            </div>
            <button type="submit" class="btn btn-primary" style="width:100%;justify-content:center;padding:12px;">
                🔐 Sign In
            </button>
        </form>

        <p style="text-align:center;margin-top:20px;font-size:0.78rem;color:var(--muted);">
            Default: <strong style="color:var(--text)">admin</strong> /
            <strong style="color:var(--text)">admin123</strong>
        </p>
    </div>
</div>
</body>
</html>
