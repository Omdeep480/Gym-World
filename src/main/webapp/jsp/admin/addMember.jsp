<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% request.setAttribute("currentPage", "members"); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Member — GymPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="../sidebar.jsp" %>

<div class="main-content">
    <div class="topbar">
        <div>
            <div class="page-title">Add New Member</div>
            <div class="breadcrumb">Dashboard › Members › Add</div>
        </div>
        <a href="${pageContext.request.contextPath}/members" class="btn btn-outline">← Back to Members</a>
    </div>

    <div class="content">
        <div class="card" style="max-width:860px;">
            <div class="card-header">
                <span class="card-title">👤 Member Registration Form</span>
            </div>
            <div class="card-body">
                <form method="post" action="${pageContext.request.contextPath}/members">
                    <input type="hidden" name="action" value="add">

                    <div class="form-grid">
                        <div class="form-group">
                            <label>First Name *</label>
                            <input type="text" name="firstName" placeholder="John" required>
                        </div>
                        <div class="form-group">
                            <label>Last Name *</label>
                            <input type="text" name="lastName" placeholder="Doe" required>
                        </div>
                        <div class="form-group">
                            <label>Email Address *</label>
                            <input type="email" name="email" placeholder="john@example.com" required>
                        </div>
                        <div class="form-group">
                            <label>Phone Number *</label>
                            <input type="tel" name="phone" placeholder="9876543210" required>
                        </div>
                        <div class="form-group">
                            <label>Date of Birth</label>
                            <input type="date" name="dateOfBirth">
                        </div>
                        <div class="form-group">
                            <label>Gender</label>
                            <select name="gender">
                                <option value="">-- Select --</option>
                                <option value="MALE">Male</option>
                                <option value="FEMALE">Female</option>
                                <option value="OTHER">Other</option>
                            </select>
                        </div>
                        <div class="form-group full">
                            <label>Address</label>
                            <textarea name="address" placeholder="Full address..."></textarea>
                        </div>
                        <div class="form-group">
                            <label>Membership Plan *</label>
                            <select name="planId" required>
                                <option value="">-- Select Plan --</option>
                                <c:forEach var="plan" items="${plans}">
                                    <option value="${plan.planId}">
                                        ${plan.planName} — ₹${plan.price} / ${plan.durationMonths} mo.
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Assign Trainer</label>
                            <select name="trainerId">
                                <option value="">-- No Trainer --</option>
                                <c:forEach var="trainer" items="${trainers}">
                                    <option value="${trainer.trainerId}">
                                        ${trainer.firstName} ${trainer.lastName} — ${trainer.specialization}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Join Date *</label>
                            <input type="date" name="joinDate" required>
                        </div>
                        <div class="form-group">
                            <label>Membership End Date *</label>
                            <input type="date" name="membershipEndDate" required>
                        </div>
                        <div class="form-group">
                            <label>Status</label>
                            <select name="status">
                                <option value="ACTIVE" selected>Active</option>
                                <option value="INACTIVE">Inactive</option>
                                <option value="EXPIRED">Expired</option>
                            </select>
                        </div>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">✅ Register Member</button>
                        <a href="${pageContext.request.contextPath}/members" class="btn btn-outline">Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
</body>
</html>
