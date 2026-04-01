<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core"     prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"      prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<% request.setAttribute("currentPage", "dashboard"); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dashboard — GymPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="../sidebar.jsp" %>

<div class="main-content">
    <div class="topbar">
        <div>
            <div class="page-title">Dashboard</div>
            <div class="breadcrumb">Welcome back, <%= username %>!</div>
        </div>
        <a href="${pageContext.request.contextPath}/members?action=add" class="btn btn-primary">
            ➕ Add Member
        </a>
    </div>

    <div class="content">
        <!-- Stats -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon red">👥</div>
                <div>
                    <div class="stat-value">${activeMembers}</div>
                    <div class="stat-label">Active Members</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon orange">🧑‍🏫</div>
                <div>
                    <div class="stat-value">${activeTrainers}</div>
                    <div class="stat-label">Active Trainers</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon green">💰</div>
                <div>
                    <div class="stat-value">₹<fmt:formatNumber value="${monthlyRevenue}" pattern="#,##0"/></div>
                    <div class="stat-label">This Month's Revenue</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon blue">📋</div>
                <div>
                    <div class="stat-value">₹<fmt:formatNumber value="${totalRevenue}" pattern="#,##0"/></div>
                    <div class="stat-label">Total Revenue</div>
                </div>
            </div>
        </div>

        <!-- Quick Links -->
        <div style="display:grid;grid-template-columns:1fr 1fr;gap:20px;margin-bottom:32px;">
            <div class="card">
                <div class="card-header">
                    <span class="card-title">⚡ Quick Actions</span>
                </div>
                <div class="card-body" style="display:flex;flex-direction:column;gap:10px;">
                    <a href="${pageContext.request.contextPath}/members?action=add"
                       class="btn btn-primary">➕ Register New Member</a>
                    <a href="${pageContext.request.contextPath}/trainers?action=add"
                       class="btn btn-outline">🧑‍🏫 Add New Trainer</a>
                    <a href="${pageContext.request.contextPath}/payments?action=add"
                       class="btn btn-success">💳 Record Payment</a>
                    <a href="${pageContext.request.contextPath}/plans"
                       class="btn btn-outline">📋 Manage Plans</a>
                </div>
            </div>

            <div class="card">
                <div class="card-header">
                    <span class="card-title">📈 Overview</span>
                </div>
                <div class="card-body">
                    <table style="font-size:0.875rem;">
                        <tr style="border-bottom:1px solid var(--border);">
                            <td style="padding:10px 0;color:var(--muted);">Active Members</td>
                            <td style="padding:10px 0;font-weight:600;">${activeMembers}</td>
                        </tr>
                        <tr style="border-bottom:1px solid var(--border);">
                            <td style="padding:10px 0;color:var(--muted);">Active Trainers</td>
                            <td style="padding:10px 0;font-weight:600;">${activeTrainers}</td>
                        </tr>
                        <tr style="border-bottom:1px solid var(--border);">
                            <td style="padding:10px 0;color:var(--muted);">Membership Plans</td>
                            <td style="padding:10px 0;font-weight:600;">${activePlans}</td>
                        </tr>
                        <tr>
                            <td style="padding:10px 0;color:var(--muted);">Total Revenue</td>
                            <td style="padding:10px 0;font-weight:600;color:var(--success);">
                                ₹<fmt:formatNumber value="${totalRevenue}" pattern="#,##0.00"/>
                            </td>
                        </tr>
                    </table>
                </div>
            </div>
        </div>

        <!-- Recent Payments -->
        <div class="card">
            <div class="card-header">
                <span class="card-title">💳 Recent Payments</span>
                <a href="${pageContext.request.contextPath}/payments" class="btn btn-outline btn-sm">View All</a>
            </div>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Member</th>
                            <th>Plan</th>
                            <th>Amount</th>
                            <th>Date</th>
                            <th>Method</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="pay" items="${recentPayments}" varStatus="s">
                            <c:if test="${s.index < 8}">
                            <tr>
                                <td style="color:var(--muted);">#${pay.paymentId}</td>
                                <td>${pay.memberName}</td>
                                <td>${pay.planName}</td>
                                <td style="font-weight:600;color:var(--success);">
                                    ₹<fmt:formatNumber value="${pay.amount}" pattern="#,##0.00"/>
                                </td>
                                <td>${pay.paymentDate}</td>
                                <td>${pay.paymentMethod}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${pay.status == 'PAID'}">
                                            <span class="badge badge-success">Paid</span>
                                        </c:when>
                                        <c:when test="${pay.status == 'PENDING'}">
                                            <span class="badge badge-warning">Pending</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-danger">Failed</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                            </c:if>
                        </c:forEach>
                        <c:if test="${empty recentPayments}">
                            <tr><td colspan="7" style="text-align:center;color:var(--muted);padding:24px;">
                                No payments recorded yet.
                            </td></tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
</body>
</html>
