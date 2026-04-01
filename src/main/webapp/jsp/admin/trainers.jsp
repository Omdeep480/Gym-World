<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% request.setAttribute("currentPage", "trainers"); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Trainers — GymPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="../sidebar.jsp" %>

<div class="main-content">
    <div class="topbar">
        <div>
            <div class="page-title">Trainers</div>
            <div class="breadcrumb">Dashboard › Trainers</div>
        </div>
        <a href="${pageContext.request.contextPath}/trainers?action=add" class="btn btn-primary">
            ➕ Add Trainer
        </a>
    </div>

    <div class="content">
        <c:if test="${param.msg == 'added'}">
            <div class="alert alert-success">✅ Trainer added successfully!</div>
        </c:if>
        <c:if test="${param.msg == 'deleted'}">
            <div class="alert alert-warning">🗑️ Trainer deleted.</div>
        </c:if>

        <div class="card">
            <div class="card-header">
                <span class="card-title">🧑‍🏫 All Trainers</span>
                <span style="color:var(--muted);font-size:0.85rem;">${trainers.size()} trainer(s)</span>
            </div>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Specialization</th>
                            <th>Experience</th>
                            <th>Salary (₹)</th>
                            <th>Joining Date</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="t" items="${trainers}">
                        <tr>
                            <td style="color:var(--muted);">#${t.trainerId}</td>
                            <td style="font-weight:600;">${t.firstName} ${t.lastName}</td>
                            <td style="color:var(--muted);font-size:0.8rem;">${t.email}</td>
                            <td>${t.phone}</td>
                            <td><span class="badge badge-info">${t.specialization}</span></td>
                            <td>${t.experienceYears} yrs</td>
                            <td style="font-weight:600;">₹${t.salary}</td>
                            <td>${t.joiningDate}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${t.active}">
                                        <span class="badge badge-success">Active</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-muted">Inactive</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/trainers?action=delete&id=${t.trainerId}"
                                   class="btn btn-danger btn-sm"
                                   onclick="return confirm('Delete this trainer?')">🗑️ Delete</a>
                            </td>
                        </tr>
                        </c:forEach>
                        <c:if test="${empty trainers}">
                            <tr><td colspan="10" style="text-align:center;color:var(--muted);padding:32px;">
                                No trainers found.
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
