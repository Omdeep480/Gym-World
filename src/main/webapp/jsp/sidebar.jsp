<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    // Auth guard — include this at top of every protected page
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    String currentPage = (String) request.getAttribute("currentPage");
    String username    = (String) session.getAttribute("username");
    String role        = (String) session.getAttribute("role");
    String initial     = username != null && !username.isEmpty()
                         ? String.valueOf(username.charAt(0)).toUpperCase() : "A";
%>
<aside class="sidebar">
    <div class="sidebar-brand">
        <div class="brand-icon">🏋️</div>
        <div>
            <div class="brand-text">GymPro</div>
            <div class="brand-sub">Management</div>
        </div>
    </div>

    <nav class="nav-section">
        <div class="nav-label">Main</div>
        <a href="<%= request.getContextPath() %>/dashboard"
           class="nav-item <%= "dashboard".equals(currentPage) ? "active" : "" %>">
            <span class="icon">📊</span> Dashboard
        </a>
        <a href="<%= request.getContextPath() %>/members"
           class="nav-item <%= "members".equals(currentPage) ? "active" : "" %>">
            <span class="icon">👥</span> Members
        </a>
        <a href="<%= request.getContextPath() %>/trainers"
           class="nav-item <%= "trainers".equals(currentPage) ? "active" : "" %>">
            <span class="icon">🧑‍🏫</span> Trainers
        </a>
        <a href="<%= request.getContextPath() %>/payments"
           class="nav-item <%= "payments".equals(currentPage) ? "active" : "" %>">
            <span class="icon">💳</span> Payments
        </a>
    </nav>

    <nav class="nav-section">
        <div class="nav-label">Settings</div>
        <a href="<%= request.getContextPath() %>/plans"
           class="nav-item <%= "plans".equals(currentPage) ? "active" : "" %>">
            <span class="icon">📋</span> Membership Plans
        </a>
    </nav>

    <div class="sidebar-footer">
        <div class="user-badge">
            <div class="user-avatar"><%= initial %></div>
            <div class="user-info">
                <div class="user-name"><%= username %></div>
                <div class="user-role"><%= role %></div>
            </div>
            <a href="<%= request.getContextPath() %>/logout" title="Logout"
               style="color:var(--muted);font-size:1.1rem;">🚪</a>
        </div>
    </div>
</aside>
