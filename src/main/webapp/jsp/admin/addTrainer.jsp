<%@ page contentType="text/html;charset=UTF-8" %>
<% request.setAttribute("currentPage", "trainers"); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Trainer — GymPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="../sidebar.jsp" %>

<div class="main-content">
    <div class="topbar">
        <div>
            <div class="page-title">Add New Trainer</div>
            <div class="breadcrumb">Dashboard › Trainers › Add</div>
        </div>
        <a href="${pageContext.request.contextPath}/trainers" class="btn btn-outline">← Back</a>
    </div>

    <div class="content">
        <div class="card" style="max-width:760px;">
            <div class="card-header">
                <span class="card-title">🧑‍🏫 Trainer Registration</span>
            </div>
            <div class="card-body">
                <form method="post" action="${pageContext.request.contextPath}/trainers">
                    <div class="form-grid">
                        <div class="form-group">
                            <label>First Name *</label>
                            <input type="text" name="firstName" placeholder="Rahul" required>
                        </div>
                        <div class="form-group">
                            <label>Last Name *</label>
                            <input type="text" name="lastName" placeholder="Sharma" required>
                        </div>
                        <div class="form-group">
                            <label>Email Address *</label>
                            <input type="email" name="email" placeholder="trainer@gym.com" required>
                        </div>
                        <div class="form-group">
                            <label>Phone *</label>
                            <input type="tel" name="phone" placeholder="9876543210" required>
                        </div>
                        <div class="form-group full">
                            <label>Specialization *</label>
                            <input type="text" name="specialization"
                                   placeholder="e.g. Strength Training & Powerlifting" required>
                        </div>
                        <div class="form-group">
                            <label>Years of Experience *</label>
                            <input type="number" name="experienceYears" min="0" max="50" value="1" required>
                        </div>
                        <div class="form-group">
                            <label>Monthly Salary (₹) *</label>
                            <input type="number" name="salary" min="0" step="0.01" placeholder="30000" required>
                        </div>
                        <div class="form-group">
                            <label>Joining Date *</label>
                            <input type="date" name="joiningDate" required>
                        </div>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">✅ Add Trainer</button>
                        <a href="${pageContext.request.contextPath}/trainers" class="btn btn-outline">Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
</body>
</html>
