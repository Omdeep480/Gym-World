<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% request.setAttribute("currentPage", "members"); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Member — GymPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="../sidebar.jsp" %>

<div class="main-content">
    <div class="topbar">
        <div>
            <div class="page-title">Edit Member</div>
            <div class="breadcrumb">Dashboard › Members › Edit #${member.memberId}</div>
        </div>
        <a href="${pageContext.request.contextPath}/members" class="btn btn-outline">← Back</a>
    </div>

    <div class="content">
        <div class="card" style="max-width:860px;">
            <div class="card-header">
                <span class="card-title">✏️ Edit: ${member.firstName} ${member.lastName}</span>
            </div>
            <div class="card-body">
                <form method="post" action="${pageContext.request.contextPath}/members">
                    <input type="hidden" name="action" value="edit">
                    <input type="hidden" name="memberId" value="${member.memberId}">

                    <div class="form-grid">
                        <div class="form-group">
                            <label>First Name *</label>
                            <input type="text" name="firstName" value="${member.firstName}" required>
                        </div>
                        <div class="form-group">
                            <label>Last Name *</label>
                            <input type="text" name="lastName" value="${member.lastName}" required>
                        </div>
                        <div class="form-group">
                            <label>Email Address *</label>
                            <input type="email" name="email" value="${member.email}" required>
                        </div>
                        <div class="form-group">
                            <label>Phone Number *</label>
                            <input type="tel" name="phone" value="${member.phone}" required>
                        </div>
                        <div class="form-group">
                            <label>Date of Birth</label>
                            <input type="date" name="dateOfBirth" value="${member.dateOfBirth}">
                        </div>
                        <div class="form-group">
                            <label>Gender</label>
                            <select name="gender">
                                <option value="">-- Select --</option>
                                <option value="MALE"   ${member.gender == 'MALE'   ? 'selected' : ''}>Male</option>
                                <option value="FEMALE" ${member.gender == 'FEMALE' ? 'selected' : ''}>Female</option>
                                <option value="OTHER"  ${member.gender == 'OTHER'  ? 'selected' : ''}>Other</option>
                            </select>
                        </div>
                        <div class="form-group full">
                            <label>Address</label>
                            <textarea name="address">${member.address}</textarea>
                        </div>
                        <div class="form-group">
                            <label>Membership Plan *</label>
                            <select name="planId" required>
                                <option value="">-- Select Plan --</option>
                                <c:forEach var="plan" items="${plans}">
                                    <option value="${plan.planId}"
                                        ${plan.planId == member.planId ? 'selected' : ''}>
                                        ${plan.planName} — ₹${plan.price}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Assign Trainer</label>
                            <select name="trainerId">
                                <option value="">-- No Trainer --</option>
                                <c:forEach var="t" items="${trainers}">
                                    <option value="${t.trainerId}"
                                        ${t.trainerId == member.trainerId ? 'selected' : ''}>
                                        ${t.firstName} ${t.lastName}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Join Date *</label>
                            <input type="date" name="joinDate" value="${member.joinDate}" required>
                        </div>
                        <div class="form-group">
                            <label>Membership End Date *</label>
                            <input type="date" name="membershipEndDate" value="${member.membershipEndDate}" required>
                        </div>
                        <div class="form-group">
                            <label>Status</label>
                            <select name="status">
                                <option value="ACTIVE"   ${member.status == 'ACTIVE'   ? 'selected' : ''}>Active</option>
                                <option value="INACTIVE" ${member.status == 'INACTIVE' ? 'selected' : ''}>Inactive</option>
                                <option value="EXPIRED"  ${member.status == 'EXPIRED'  ? 'selected' : ''}>Expired</option>
                            </select>
                        </div>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">💾 Save Changes</button>
                        <a href="${pageContext.request.contextPath}/members" class="btn btn-outline">Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
</body>
</html>
