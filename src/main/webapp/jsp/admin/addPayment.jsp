<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% request.setAttribute("currentPage", "payments"); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Record Payment — GymPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="../sidebar.jsp" %>

<div class="main-content">
    <div class="topbar">
        <div>
            <div class="page-title">Record Payment</div>
            <div class="breadcrumb">Dashboard › Payments › Add</div>
        </div>
        <a href="${pageContext.request.contextPath}/payments" class="btn btn-outline">← Back</a>
    </div>

    <div class="content">
        <div class="card" style="max-width:680px;">
            <div class="card-header">
                <span class="card-title">💳 New Payment Entry</span>
            </div>
            <div class="card-body">
                <form method="post" action="${pageContext.request.contextPath}/payments">
                    <div class="form-grid">
                        <div class="form-group">
                            <label>Member *</label>
                            <select name="memberId" required>
                                <option value="">-- Select Member --</option>
                                <c:forEach var="m" items="${members}">
                                    <option value="${m.memberId}">${m.firstName} ${m.lastName} (${m.phone})</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Membership Plan *</label>
                            <select name="planId" required>
                                <option value="">-- Select Plan --</option>
                                <c:forEach var="p" items="${plans}">
                                    <option value="${p.planId}">${p.planName} — ₹${p.price}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Amount (₹) *</label>
                            <input type="number" name="amount" min="0" step="0.01" placeholder="0.00" required>
                        </div>
                        <div class="form-group">
                            <label>Payment Date *</label>
                            <input type="date" name="paymentDate" required>
                        </div>
                        <div class="form-group">
                            <label>Payment Method *</label>
                            <select name="paymentMethod" required>
                                <option value="CASH">💵 Cash</option>
                                <option value="CARD">💳 Card</option>
                                <option value="UPI">📱 UPI</option>
                                <option value="BANK_TRANSFER">🏦 Bank Transfer</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Status *</label>
                            <select name="status" required>
                                <option value="PAID" selected>✅ Paid</option>
                                <option value="PENDING">⏳ Pending</option>
                                <option value="FAILED">❌ Failed</option>
                            </select>
                        </div>
                        <div class="form-group full">
                            <label>Remarks</label>
                            <input type="text" name="remarks" placeholder="Optional notes...">
                        </div>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn btn-success">💾 Record Payment</button>
                        <a href="${pageContext.request.contextPath}/payments" class="btn btn-outline">Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
</body>
</html>
