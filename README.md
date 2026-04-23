# 🎓 Student Management System — SQL Database Project

<div align="center">

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-DDL%20%7C%20DML%20%7C%20DQL-orange?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Complete-brightgreen?style=for-the-badge)
![Tables](https://img.shields.io/badge/Tables-7-blue?style=for-the-badge)

> **A fully normalized relational database system** designed to manage students, faculty, courses, enrollments, attendance, and grades — built with MySQL, covering all core SQL concepts.

</div>

---

## 📁 Project Structure

```
StudentManagementSystem/
├── students.SQL          # Full schema + data + queries
├── README.md             # Project documentation
└── screenshots/
    ├── Students.png
    ├── Faculty.png
    ├── Departments.png
    ├── Courses.png
    ├── Enrollments.png
    ├── Attendance.png
    └── Grades.png
```

---

## 🗄️ Database Schema

### Entity Relationship Overview

```
Departments ◄──── Students ────► Enrollments ────► Courses ◄──── Faculty
                     │                                  │
                     ▼                                  ▼
                 Attendance                           Grades
```

---

## 📊 Tables

### 1. 🏢 Departments

Stores all academic departments in the institution.

| Column | Type | Constraint | Description |
|---|---|---|---|
| `department_id` | INT | PRIMARY KEY | Unique department identifier |
| `department_name` | VARCHAR(50) | NOT NULL | Name of the department |

**Sample Data:**

| department_id | department_name |
|---|---|
| 1 | Computer Science |
| 2 | Mechanical |
| 3 | Civil |
| 4 | Electrical |
| 5 | IT |
| 6 | AI |
| 7 | Data Science |
| 8 | Chemical |
| 9 | Automobile |
| 10 | Electronics |

---

### 2. 🎓 Students

Stores all student personal and academic details.

| Column | Type | Constraint | Description |
|---|---|---|---|
| `student_id` | INT | PRIMARY KEY | Unique student identifier |
| `name` | VARCHAR(50) | — | Full name of the student |
| `dob` | DATE | — | Date of birth |
| `gender` | VARCHAR(10) | — | Gender |
| `email` | VARCHAR(100) | — | Email address |
| `phone_number` | VARCHAR(15) | — | Contact number |
| `address` | VARCHAR(100) | — | Residential address |
| `admission_date` | DATE | — | Date of admission |
| `department_id` | INT | FOREIGN KEY → Departments | Enrolled department |

**Sample Data:**

| student_id | name | dob | gender | email | phone_number | address | admission_date | department_id |
|---|---|---|---|---|---|---|---|---|
| 1 | Amit | 2002-01-01 | Male | amit@gmail.com | 9876543210 | Surat | 2022-06-01 | 1 |
| 2 | Riya | 2002-02-02 | Female | riya@gmail.com | 9876543211 | Delhi | 2022-06-01 | 1 |
| 3 | Rahul | 2002-03-03 | Male | rahul@gmail.com | 9876543212 | Mumbai | 2022-06-01 | 2 |
| 4 | Sneha | 2002-04-04 | Female | sneha@gmail.com | 9876543213 | Pune | 2022-06-01 | 3 |
| 5 | Karan | 2002-05-05 | Male | karan@gmail.com | 9876543214 | Surat | 2022-06-01 | 1 |
| 6 | Neha | 2002-06-06 | Female | neha@gmail.com | 9876543215 | Delhi | 2022-06-01 | 2 |
| 7 | Vikas | 2002-07-07 | Male | vikas@gmail.com | 9876543216 | Mumbai | 2022-06-01 | 1 |
| 8 | Pooja | 2002-08-08 | Female | pooja@gmail.com | 9876543217 | Surat | 2022-06-01 | 4 |
| 9 | Arjun | 2002-09-09 | Male | arjun@gmail.com | 9876543218 | Delhi | 2022-06-01 | 1 |
| 10 | Meera | 2002-10-10 | Female | meera@gmail.com | 9876543219 | Pune | 2022-06-01 | 3 |

---

### 3. 👩‍🏫 Faculty

Stores all faculty members and their department assignments.

| Column | Type | Constraint | Description |
|---|---|---|---|
| `faculty_id` | INT | PRIMARY KEY | Unique faculty identifier |
| `name` | VARCHAR(50) | — | Full name |
| `email` | VARCHAR(100) | — | Email address |
| `phone_number` | VARCHAR(15) | — | Contact number |
| `department_id` | INT | FOREIGN KEY → Departments | Assigned department |

**Sample Data:**

| faculty_id | name | email | phone_number | department_id |
|---|---|---|---|---|
| 1 | Dr Sharma | sharma@gmail.com | 9123456780 | 1 |
| 2 | Dr Patel | patel@gmail.com | 9123456781 | 2 |
| 3 | Dr Khan | khan@gmail.com | 9123456782 | 3 |
| 4 | Dr Mehta | mehta@gmail.com | 9123456783 | 4 |
| 5 | Dr Rao | rao@gmail.com | 9123456784 | 5 |
| 6 | Dr Singh | singh@gmail.com | 9123456785 | 6 |
| 7 | Dr Das | das@gmail.com | 9123456786 | 7 |
| 8 | Dr Iyer | iyer@gmail.com | 9123456787 | 8 |
| 9 | Dr Verma | verma@gmail.com | 9123456788 | 9 |
| 10 | Dr Joshi | joshi@gmail.com | 9123456789 | 10 |

---

### 4. 📚 Courses

Stores all courses and the faculty assigned to teach them.

| Column | Type | Constraint | Description |
|---|---|---|---|
| `course_id` | INT | PRIMARY KEY | Unique course identifier |
| `course_name` | VARCHAR(50) | — | Name of the course |
| `faculty_id` | INT | FOREIGN KEY → Faculty | Teaching faculty |

**Sample Data:**

| course_id | course_name | faculty_id |
|---|---|---|
| 1 | DBMS | 1 |
| 2 | Thermodynamics | 2 |
| 3 | Structures | 3 |
| 4 | Circuits | 4 |
| 5 | AI Basics | 5 |
| 6 | ML | 6 |
| 7 | Data Mining | 7 |
| 8 | Chemistry | 8 |
| 9 | Automobile Engg | 9 |
| 10 | Electronics | 10 |

---

### 5. 📝 Enrollments

Tracks which student is enrolled in which course, with a unique constraint to prevent duplicates.

| Column | Type | Constraint | Description |
|---|---|---|---|
| `enrollment_id` | INT | PRIMARY KEY | Unique enrollment identifier |
| `student_id` | INT | FOREIGN KEY → Students | Enrolled student |
| `course_id` | INT | FOREIGN KEY → Courses | Enrolled course |
| `enrollment_date` | DATE | — | Date of enrollment |
| *(composite)* | — | UNIQUE(student_id, course_id) | Prevents duplicate enrollments |

**Sample Data:**

| enrollment_id | student_id | course_id | enrollment_date |
|---|---|---|---|
| 1 | 1 | 1 | 2022-07-01 |
| 2 | 2 | 2 | 2022-07-02 |
| 3 | 3 | 3 | 2022-07-03 |
| 4 | 4 | 4 | 2022-07-04 |
| 5 | 5 | 5 | 2022-07-05 |
| 6 | 6 | 6 | 2022-07-06 |
| 7 | 7 | 7 | 2022-07-07 |
| 8 | 8 | 8 | 2022-07-08 |
| 9 | 9 | 9 | 2022-07-09 |
| 10 | 10 | 10 | 2022-07-10 |

---

### 6. 📅 Attendance

Records daily attendance per student per course with status tracking.

| Column | Type | Constraint | Description |
|---|---|---|---|
| `attendance_id` | INT | PRIMARY KEY | Unique attendance record |
| `student_id` | INT | FOREIGN KEY → Students | Student reference |
| `course_id` | INT | FOREIGN KEY → Courses | Course reference |
| `attendance_date` | DATE | — | Date of class |
| `status` | VARCHAR(10) | — | Present / Absent / Late |

**Sample Data:**

| attendance_id | student_id | course_id | attendance_date | status |
|---|---|---|---|---|
| 1 | 1 | 1 | 2022-07-02 | Present |
| 2 | 2 | 2 | 2022-07-03 | Absent |
| 3 | 3 | 3 | 2022-07-04 | Present |
| 4 | 4 | 4 | 2022-07-05 | Late |
| 5 | 5 | 5 | 2022-07-06 | Present |
| 6 | 6 | 6 | 2022-07-07 | Absent |
| 7 | 7 | 7 | 2022-07-08 | Present |
| 8 | 8 | 8 | 2022-07-09 | Late |
| 9 | 9 | 9 | 2022-07-10 | Present |
| 10 | 10 | 10 | 2022-07-11 | Absent |

---

### 7. 🏆 Grades

Stores the marks and letter grade each student received per course.

| Column | Type | Constraint | Description |
|---|---|---|---|
| `grade_id` | INT | PRIMARY KEY | Unique grade record |
| `student_id` | INT | FOREIGN KEY → Students | Student reference |
| `course_id` | INT | FOREIGN KEY → Courses | Course reference |
| `marks_obtained` | INT | — | Marks scored (out of 100) |
| `grade` | VARCHAR(2) | — | Letter grade (A/B/C/D) |

**Sample Data:**

| grade_id | student_id | course_id | marks_obtained | grade |
|---|---|---|---|---|
| 1 | 1 | 1 | 85 | A |
| 2 | 2 | 2 | 75 | B |
| 3 | 3 | 3 | 65 | C |
| 4 | 4 | 4 | 55 | D |
| 5 | 5 | 5 | 95 | A |
| 6 | 6 | 6 | 45 | D |
| 7 | 7 | 7 | 88 | A |
| 8 | 8 | 8 | 70 | B |
| 9 | 9 | 9 | 92 | A |
| 10 | 10 | 10 | 60 | C |

---

## 🔧 SQL Concepts Covered

| # | Concept | Description |
|---|---|---|
| 1 | **DDL** | `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE` |
| 2 | **DML — CRUD** | `INSERT`, `UPDATE`, `DELETE` |
| 3 | **Clauses** | `WHERE`, `HAVING`, `LIMIT`, `ORDER BY`, `GROUP BY` |
| 4 | **Operators** | `AND`, `OR`, `NOT`, `IN`, `BETWEEN` |
| 5 | **Aggregate Functions** | `AVG()`, `COUNT()`, `MAX()`, `MIN()` |
| 6 | **JOINs** | `INNER`, `LEFT`, `RIGHT`, `FULL OUTER` (via UNION) |
| 7 | **Subqueries** | Scalar and correlated subqueries |
| 8 | **Date Functions** | `MONTH()`, `YEAR()`, `CURDATE()`, `DATE_FORMAT()` |
| 9 | **String Functions** | `UPPER()`, `TRIM()`, `IFNULL()` |
| 10 | **Window Functions** | `RANK()`, `COUNT() OVER`, partition/order clauses |
| 11 | **CASE Expressions** | Conditional logic for performance & attendance categories |

---

## ⚡ Key Queries Snapshot

```sql
-- 🏅 Rank students by marks
SELECT student_id, marks_obtained,
  RANK() OVER (ORDER BY marks_obtained DESC) AS rank_no
FROM Grades;

-- 📊 Attendance category per student
SELECT student_id,
  CASE
    WHEN COUNT(CASE WHEN status='Present' THEN 1 END)*100/COUNT(*) > 80 THEN 'Regular'
    WHEN COUNT(CASE WHEN status='Present' THEN 1 END)*100/COUNT(*) BETWEEN 50 AND 80 THEN 'Irregular'
    ELSE 'Defaulter'
  END AS category
FROM Attendance
GROUP BY student_id;

-- 🔗 Students with their department (INNER JOIN)
SELECT s.name, d.department_name
FROM Students s
INNER JOIN Departments d ON s.department_id = d.department_id;
```

---

## 🚀 How to Run

```bash
# 1. Open MySQL CLI or MySQL Workbench
mysql -u root -p

# 2. Run the SQL file
SOURCE /path/to/students.SQL;

# 3. Verify tables
USE d;
SHOW TABLES;
```

---

## 📌 Constraints & Keys Summary

| Table | Primary Key | Foreign Key(s) | Unique Constraint |
|---|---|---|---|
| Departments | department_id | — | — |
| Students | student_id | department_id | — |
| Faculty | faculty_id | department_id | — |
| Courses | course_id | faculty_id | — |
| Enrollments | enrollment_id | student_id, course_id | (student_id, course_id) |
| Attendance | attendance_id | student_id, course_id | — |
| Grades | grade_id | student_id, course_id | — |

---

## 👨‍💻 Author

> Built as a comprehensive SQL learning project covering database design, normalization, and advanced query techniques.

---

<div align="center">

⭐ **Star this repo if it helped you learn SQL!** ⭐

`MySQL` · `Relational Database` · `SQL Queries` · `Academic Project`

</div>"# students-performance" 
