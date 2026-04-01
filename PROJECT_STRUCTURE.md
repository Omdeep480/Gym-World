# Gym Management System - Project Structure

```
GymManagementSystem/
├── src/main/
│   ├── java/com/gym/
│   │   ├── model/
│   │   │   ├── Member.java
│   │   │   ├── Trainer.java
│   │   │   ├── MembershipPlan.java
│   │   │   ├── Payment.java
│   │   │   └── User.java
│   │   ├── dao/
│   │   │   ├── DBConnection.java
│   │   │   ├── MemberDAO.java
│   │   │   ├── TrainerDAO.java
│   │   │   ├── MembershipPlanDAO.java
│   │   │   └── PaymentDAO.java
│   │   ├── servlet/
│   │   │   ├── LoginServlet.java
│   │   │   ├── LogoutServlet.java
│   │   │   ├── DashboardServlet.java
│   │   │   ├── MemberServlet.java
│   │   │   ├── TrainerServlet.java
│   │   │   ├── MembershipPlanServlet.java
│   │   │   └── PaymentServlet.java
│   │   └── util/
│   │       └── PasswordUtil.java
│   └── webapp/
│       ├── WEB-INF/
│       │   └── web.xml
│       ├── css/
│       │   └── style.css
│       ├── js/
│       │   └── main.js
│       └── jsp/
│           ├── login.jsp
│           ├── admin/
│           │   ├── dashboard.jsp
│           │   ├── members.jsp
│           │   ├── addMember.jsp
│           │   ├── editMember.jsp
│           │   ├── trainers.jsp
│           │   ├── addTrainer.jsp
│           │   ├── plans.jsp
│           │   └── payments.jsp
│           └── member/
│               └── profile.jsp
├── lib/
│   ├── mysql-connector-java-8.0.33.jar
│   └── javax.servlet-api-4.0.1.jar
└── database/
    └── gym_db.sql
```

## Setup Instructions
1. Install Apache Tomcat 9+
2. Install MySQL 8+
3. Run gym_db.sql to create the database
4. Add JAR files to /lib
5. Deploy WAR to Tomcat webapps/
6. Access: http://localhost:8080/GymManagementSystem/
   - Admin: admin / admin123
