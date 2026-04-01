# Gym Management System

A Java EE web application for managing gym members, trainers, payments, and membership plans.

---

## ✅ Bugs Fixed in This Version

| # | File | Bug | Fix |
|---|------|-----|-----|
| 1 | `web.xml` | **ROOT CAUSE of "Page Not Found"** — no servlet mappings, so URLs like `/dashboard`, `/members`, `/trainers` returned 404 after login | Added explicit `<servlet>` + `<servlet-mapping>` for all 7 servlets; added `metadata-complete="false"` so annotation scanning works too |
| 2 | `web.xml` | References to `/jsp/error404.jsp` and `/jsp/error500.jsp` that don't exist — caused a crash loop on any 404 | Removed the broken `<error-page>` entries |
| 3 | `DBConnection.java` | Shared single `static Connection` — not thread-safe, breaks under concurrent requests | Refactored to create a fresh `Connection` per call (callers use try-with-resources) |
| 4 | All servlets | `checkAuth()` sent a redirect but **did not stop execution** — caused `IllegalStateException: response already committed` | Renamed to `isAuthenticated()` returning `boolean`; all callers do `if (!isAuthenticated(...)) return;` |
| 5 | `MemberDAO.java` | `setInt()` on `planId`/`trainerId` when value is `0` inserts `0` instead of `NULL` into FK columns — causes FK constraint errors | Use `setNull(Types.INTEGER)` when value is 0 |
| 6 | `PaymentDAO.java` | `SUM(amount)` returns `NULL` when there are no payments, causing `NullPointerException` in dashboard | Wrapped with `COALESCE(SUM(amount), 0)` |

---

## 🚀 Setup & Run

### Prerequisites
- Java 11+
- Apache Tomcat 9.x (must match `javax.servlet` API 4.0)
- MySQL 8.x
- Maven 3.6+

### Step 1 — Database
```bash
mysql -u root -p < database_setup.sql
```

### Step 2 — Configure DB credentials
Edit `src/main/java/com/gym/dao/DBConnection.java`:
```java
private static final String URL      = "jdbc:mysql://localhost:3306/gym_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
private static final String USERNAME = "root";    // ← your MySQL username
private static final String PASSWORD = "root";    // ← your MySQL password
```

### Step 3 — Build
```bash
mvn clean package
```
This produces `target/GymManagementSystem.war`.

### Step 4 — Deploy
Copy the WAR to Tomcat's webapps folder:
```bash
cp target/GymManagementSystem.war /path/to/tomcat/webapps/
```

### Step 5 — Access
Open: `http://localhost:8080/GymManagementSystem/`

**Default login:** `admin` / `admin123`

---

## 📁 Project Structure

```
src/main/
├── java/com/gym/
│   ├── dao/          # Database access (DBConnection, MemberDAO, etc.)
│   ├── model/        # POJOs (Member, Trainer, Payment, etc.)
│   └── servlet/      # HTTP servlets (Login, Dashboard, Members, etc.)
└── webapp/
    ├── WEB-INF/web.xml
    ├── css/style.css
    ├── js/main.js
    ├── index.jsp     # Redirects to /login
    └── jsp/
        ├── login.jsp
        ├── sidebar.jsp
        └── admin/    # dashboard, members, trainers, payments, plans JSPs
```
