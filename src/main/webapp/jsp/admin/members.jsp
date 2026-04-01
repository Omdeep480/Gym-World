<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% request.setAttribute("currentPage", "members"); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Members — GymPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="../sidebar.jsp" %>

<div class="main-content">
    <div class="topbar">
        <div>
            <div class="page-title">Members</div>
            <div class="breadcrumb">Dashboard › Members</div>
        </div>
        <a href="${pageContext.request.contextPath}/members?action=add" class="btn btn-primary">
            ➕ Add Member
        </a>
    </div>

    <div class="content">
        <!-- Alert messages -->
        <c:if test="${param.msg == 'added'}">
            <div class="alert alert-success">✅ Member added successfully!</div>
        </c:if>
        <c:if test="${param.msg == 'updated'}">
            <div class="alert alert-success">✅ Member updated successfully!</div>
        </c:if>
        <c:if test="${param.msg == 'deleted'}">
            <div class="alert alert-warning">🗑️ Member deleted successfully.</div>
        </c:if>
        <c:if test="${param.msg == 'error'}">
            <div class="alert alert-danger">❌ Operation failed. Please try again.</div>
        </c:if>

        <div class="card">
            <div class="card-header">
                <span class="card-title">👥 All Members</span>
                <!-- Search -->
                <form method="get" action="${pageContext.request.contextPath}/members"
                      style="display:flex;gap:10px;align-items:center;">
                    <input type="hidden" name="action" value="search">
                    <div class="search-box">
                        <span class="search-icon">🔍</span>
                        <input type="text" name="q" placeholder="Search members..."
                               value="${searchQuery}" style="padding-left:38px;width:240px;">
                    </div>
                    <button type="submit" class="btn btn-outline btn-sm">Search</button>
                    <c:if test="${not empty searchQuery}">
                        <a href="${pageContext.request.contextPath}/members" class="btn btn-outline btn-sm">Clear</a>
                    </c:if>
                </form>
            </div>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>#ID</th>
                            <th>Name</th>
                            <th>Phone</th>
                            <th>Email</th>
                            <th>Plan</th>
                            <th>Trainer</th>
                            <th>Join Date</th>
                            <th>Expiry</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="m" items="${members}">
                        <tr>
                            <td style="color:var(--muted);">#${m.memberId}</td>
                            <td style="font-weight:600;">${m.firstName} ${m.lastName}</td>
                            <td>${m.phone}</td>
                            <td style="color:var(--muted);font-size:0.8rem;">${m.email}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty m.planName}">
                                        <span class="badge badge-info">${m.planName}</span>
                                    </c:when>
                                    <c:otherwise><span style="color:var(--muted)">—</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty m.trainerName}">${m.trainerName}</c:when>
                                    <c:otherwise><span style="color:var(--muted)">—</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>${m.joinDate}</td>
                            <td>${m.membershipEndDate}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${m.status == 'ACTIVE'}">
                                        <span class="badge badge-success">Active</span>
                                    </c:when>
                                    <c:when test="${m.status == 'EXPIRED'}">
                                        <span class="badge badge-danger">Expired</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-muted">Inactive</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <div style="display:flex;gap:6px;">
                                    <a href="${pageContext.request.contextPath}/members?action=edit&id=${m.memberId}"
                                       class="btn btn-warning btn-sm">✏️</a>
                                    <a href="${pageContext.request.contextPath}/members?action=delete&id=${m.memberId}"
                                       class="btn btn-danger btn-sm"
                                       onclick="return confirm('Delete this member?')">🗑️</a>
                                </div>
                            </td>
                        </tr>
                        </c:forEach>
                        <c:if test="${empty members}">
                            <tr><td colspan="10" style="text-align:center;color:var(--muted);padding:32px;">
                                No members found.
                                <a href="${pageContext.request.contextPath}/members?action=add"
                                   style="color:var(--primary);">Add the first one!</a>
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
