# 🎓 Student Management System — SQL Project

![SQL](https://img.shields.io/badge/Database-MySQL-blue?style=for-the-badge&logo=mysql&logoColor=white)
![Status](https://img.shields.io/badge/Status-Complete-success?style=for-the-badge)
![License](https://img.shields.io/badge/License-Academic-orange?style=for-the-badge)

> A fully structured relational database project built with **MySQL**, covering real-world academic operations — from student enrollment and attendance tracking to grades and faculty management.

---

## 📁 Repository Structure

```
📦 Student-Management-SQL/
├── 📄 students.SQL          # Full SQL script (schema + data + queries)
└── 📂 TABLES/               # Screenshots of all database tables
    ├── s1.png               # Students table
    ├── d1.png               # Departments table
    ├── f1.png               # Faculty table
    ├── c1.png               # Courses table
    ├── e1.png               # Enrollments table
    ├── a1.png               # Attendance table
    └── g1.png               # Grades table
```

---

## 🗄️ Database Schema

The database `d` consists of **7 interrelated tables** following proper normalization and referential integrity using primary & foreign keys.

### Entity Relationship Overview

| Table | Description |
|-------|-------------|
| `Students` | Core student info — name, DOB, gender, contact, department |
| `Departments` | 10 engineering departments |
| `Faculty` | Faculty members linked to departments |
| `Courses` | Courses taught by faculty |
| `Enrollments` | Student ↔ Course mapping with enrollment date |
| `Attendance` | Per-student, per-course daily attendance status |
| `Grades` | Marks and letter grades per student per course |

---

## 📸 Table Screenshots

### 👨‍🎓 Students
> Stores personal and academic details of each student.

![Students Table](TABLES/s1.png)

---

### 🏛️ Departments
> Lists all 10 engineering departments available in the institution.

![Departments Table](TABLES/d1.png)

---

### 👨‍🏫 Faculty
> Faculty members with their contact info and department assignment.

![Faculty Table](TABLES/f1.png)

---

### 📚 Courses
> Courses offered, each mapped to a faculty member.

![Courses Table](TABLES/c1.png)

---

### 📋 Enrollments
> Records which student enrolled in which course and when.

![Enrollments Table](TABLES/e1.png)

---

### 🗓️ Attendance
> Daily attendance records with status: Present / Absent / Late.

![Attendance Table](TABLES/a1.png)

---

### 📊 Grades
> Marks obtained and letter grade assigned per student per course.

![Grades Table](TABLES/g1.png)

---

## ⚙️ SQL Concepts Covered

This project demonstrates a wide range of SQL concepts through practical queries:

### 🔧 DDL & DML
- `CREATE TABLE` with constraints (PRIMARY KEY, FOREIGN KEY, UNIQUE)
- `INSERT`, `UPDATE`, `DELETE` (CRUD operations)

### 🔍 Clauses & Operators
- `WHERE`, `HAVING`, `LIMIT`
- `AND`, `OR`, `NOT`, `BETWEEN`, `IN`

### 📐 Joins
| Join Type | Use Case |
|-----------|----------|
| `INNER JOIN` | Students with their department names |
| `LEFT JOIN` | Students not enrolled in any course |
| `RIGHT JOIN` | Courses without an assigned faculty |
| `FULL OUTER JOIN` (via UNION) | Students with or without grades |

### 📈 Aggregate & Window Functions
- `AVG()`, `COUNT()`, `MAX()`, `MIN()`
- `RANK() OVER (ORDER BY ...)` — student ranking by marks
- `COUNT() OVER (PARTITION BY ...)` — cumulative attendance
- Running totals using `ORDER BY` in window functions

### 🧮 CASE Expressions
- Student performance labels: *Excellent / Good / Needs Improvement*
- Attendance categories: *Regular / Irregular / Defaulter*

### 📅 Date & String Functions
- `MONTH()`, `YEAR()`, `CURDATE()`, `DATE_FORMAT()`
- `UPPER()`, `TRIM()`, `IFNULL()`

### 🔗 Subqueries
- Students with marks above average
- Faculty not assigned to any course

---

## 🚀 How to Run

1. Open **MySQL Workbench** or any MySQL-compatible client.
2. Run the `students.SQL` file:
   ```sql
   SOURCE path/to/students.SQL;
   ```
3. Switch to the database:
   ```sql
   USE d;
   ```
4. Execute any query from the script to explore the data.

---

## 📌 Sample Queries

```sql
-- Top scoring students
SELECT * FROM Grades ORDER BY marks_obtained DESC LIMIT 10;

-- Students in Computer Science department
SELECT s.* FROM Students s
JOIN Departments d ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';

-- Student performance classification
SELECT student_id, marks_obtained,
  CASE
    WHEN marks_obtained > 90 THEN 'Excellent'
    WHEN marks_obtained BETWEEN 75 AND 90 THEN 'Good'
    ELSE 'Needs Improvement'
  END AS performance
FROM Grades;

-- Rank students by marks
SELECT student_id, marks_obtained,
  RANK() OVER (ORDER BY marks_obtained DESC) AS rank_no
FROM Grades;
```

---

## 👨‍💻 Author

> Built as a final SQL project covering end-to-end database design and querying concepts using MySQL.

---

## 📜 License

This project is created for **academic and learning purposes** only.
