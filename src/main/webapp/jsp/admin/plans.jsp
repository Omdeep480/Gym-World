<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<% request.setAttribute("currentPage", "plans"); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Membership Plans — GymPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="../sidebar.jsp" %>

<div class="main-content">
    <div class="topbar">
        <div>
            <div class="page-title">Membership Plans</div>
            <div class="breadcrumb">Dashboard › Plans</div>
        </div>
    </div>

    <div class="content">
        <c:if test="${param.msg == 'added'}">
            <div class="alert alert-success">✅ Plan added successfully!</div>
        </c:if>
        <c:if test="${param.msg == 'deleted'}">
            <div class="alert alert-warning">🗑️ Plan deleted.</div>
        </c:if>

        <div style="display:grid;grid-template-columns:1fr 1.5fr;gap:24px;align-items:start;">
            <!-- Add Plan Form -->
            <div class="card">
                <div class="card-header">
                    <span class="card-title">➕ Add New Plan</span>
                </div>
                <div class="card-body">
                    <form method="post" action="${pageContext.request.contextPath}/plans">
                        <div class="form-group" style="margin-bottom:14px;">
                            <label>Plan Name *</label>
                            <input type="text" name="planName" placeholder="Premium Annual" required>
                        </div>
                        <div class="form-group" style="margin-bottom:14px;">
                            <label>Duration (months) *</label>
                            <input type="number" name="durationMonths" min="1" max="24" value="1" required>
                        </div>
                        <div class="form-group" style="margin-bottom:14px;">
                            <label>Price (₹) *</label>
                            <input type="number" name="price" min="0" step="0.01" placeholder="999.00" required>
                        </div>
                        <div class="form-group" style="margin-bottom:14px;">
                            <label>Description</label>
                            <textarea name="description" placeholder="What's included..."></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary" style="width:100%;justify-content:center;">
                            ✅ Add Plan
                        </button>
                    </form>
                </div>
            </div>

            <!-- Plans List -->
            <div class="card">
                <div class="card-header">
                    <span class="card-title">📋 All Plans</span>
                </div>
                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Plan Name</th>
                                <th>Duration</th>
                                <th>Price</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="p" items="${plans}">
                            <tr>
                                <td>
                                    <div style="font-weight:600;">${p.planName}</div>
                                    <div style="font-size:0.78rem;color:var(--muted);">${p.description}</div>
                                </td>
                                <td>${p.durationMonths} month(s)</td>
                                <td style="font-weight:700;color:var(--success);">
                                    ₹<fmt:formatNumber value="${p.price}" pattern="#,##0.00"/>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${p.active}">
                                            <span class="badge badge-success">Active</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-muted">Inactive</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/plans?action=delete&id=${p.planId}"
                                       class="btn btn-danger btn-sm"
                                       onclick="return confirm('Delete this plan?')">🗑️</a>
                                </td>
                            </tr>
                            </c:forEach>
                            <c:if test="${empty plans}">
                                <tr><td colspan="5" style="text-align:center;color:var(--muted);padding:24px;">
                                    No plans yet.
                                </td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
