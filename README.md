# University Issue Management System

A full-stack **Java web application** built using **JSP, Servlets, JDBC, and MySQL** to manage and track issues within a university environment. The system provides role-based access for **Students, Faculty, Admin, and Principal/Management**, enabling efficient issue reporting, assignment, and resolution.


## 🚀 Key Features

### Student Module
- Secure student login  
- Raise new issues (academic, infrastructure, administrative)  
- View status of submitted issues  

### Faculty Module
- Faculty login  
- View assigned issues  
- Update issue status or resolve issues  

### Admin Module
- Manage users (add/update/delete students and faculty)  
- **Assign each issue to a particular faculty member**  
- Track all reported issues  
- Generate reports for monitoring  

### Principal / Management Module
- View consolidated issue reports  
- Monitor resolution progress  
- Analyze department-wise and semester-wise issues  

---

## 🛠️ Technology Stack
- **Backend:** Java (JDK 17+), Servlets, JSP, JDBC, MySQL  
- **Frontend:** HTML5, CSS3, JSP, Bootstrap  
- **Server:** Apache Tomcat 9.0  
- **IDE:** Eclipse IDE for Enterprise Java Developers  

---

## 📊 Database Tables
- `users` → login credentials & user roles  
- `students` → student details  
- `faculty` → faculty details  
- `departments` → department list  
- `issues` → reported issues & their status  

---

## ⚙️ How It Works
1. Students log in and submit issues.  
2. Admin assigns each issue to a particular faculty member.  
3. Faculty updates issue status or resolves issues.  
4. Principal/Management views consolidated reports for performance analysis.

---

## 🎯 Use Cases
- University internal issue tracking system  
- Academic and administrative issue management  
- Full-stack Java web development practice  
- Hands-on project for learning Servlets, JSP, and JDBC  

---

## ▶️ How to Run
1. Import the project into **Eclipse IDE**  
2. Configure **Apache Tomcat 9**  
3. Create **MySQL database** using the provided SQL file (`university_issue_db.sql`)  
4. Update DB credentials in `DBConnection.java`  
5. Run the server and open in browser:  http://localhost:8080/UniversityIssueManagement
