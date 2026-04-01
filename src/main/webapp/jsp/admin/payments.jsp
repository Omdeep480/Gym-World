<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<% request.setAttribute("currentPage", "payments"); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Payments — GymPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="../sidebar.jsp" %>

<div class="main-content">
    <div class="topbar">
        <div>
            <div class="page-title">Payments</div>
            <div class="breadcrumb">Dashboard › Payments</div>
        </div>
        <a href="${pageContext.request.contextPath}/payments?action=add" class="btn btn-primary">
            ➕ Record Payment
        </a>
    </div>

    <div class="content">
        <c:if test="${param.msg == 'added'}">
            <div class="alert alert-success">✅ Payment recorded successfully!</div>
        </c:if>

        <div class="card">
            <div class="card-header">
                <span class="card-title">💳 Payment History</span>
                <span style="color:var(--muted);font-size:0.85rem;">${payments.size()} record(s)</span>
            </div>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>#ID</th>
                            <th>Member</th>
                            <th>Plan</th>
                            <th>Amount</th>
                            <th>Date</th>
                            <th>Method</th>
                            <th>Status</th>
                            <th>Remarks</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${payments}">
                        <tr>
                            <td style="color:var(--muted);">#${p.paymentId}</td>
                            <td style="font-weight:600;">${p.memberName}</td>
                            <td>${p.planName}</td>
                            <td style="font-weight:700;color:var(--success);">
                                ₹<fmt:formatNumber value="${p.amount}" pattern="#,##0.00"/>
                            </td>
                            <td>${p.paymentDate}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${p.paymentMethod == 'CASH'}">💵 Cash</c:when>
                                    <c:when test="${p.paymentMethod == 'CARD'}">💳 Card</c:when>
                                    <c:when test="${p.paymentMethod == 'UPI'}">📱 UPI</c:when>
                                    <c:otherwise>🏦 Bank Transfer</c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${p.status == 'PAID'}">
                                        <span class="badge badge-success">Paid</span>
                                    </c:when>
                                    <c:when test="${p.status == 'PENDING'}">
                                        <span class="badge badge-warning">Pending</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-danger">Failed</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td style="color:var(--muted);font-size:0.8rem;">
                                <c:choose>
                                    <c:when test="${not empty p.remarks}">${p.remarks}</c:when>
                                    <c:otherwise>—</c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                        </c:forEach>
                        <c:if test="${empty payments}">
                            <tr><td colspan="8" style="text-align:center;color:var(--muted);padding:32px;">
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
