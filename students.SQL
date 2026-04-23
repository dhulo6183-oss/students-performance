CREATE DATABASE d;
USE d;

-- Departments
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

-- Students
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    dob DATE,
    gender VARCHAR(10),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    address VARCHAR(100),
    admission_date DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- Faculty
CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- Courses
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    faculty_id INT,
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id)
);

-- Enrollments
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    UNIQUE(student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Attendance
CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    attendance_date DATE,
    status VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Grades
CREATE TABLE Grades (
    grade_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks_obtained INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    grade VARCHAR(2)
);

INSERT INTO Departments VALUES
(1,'Computer Science'),
(2,'Mechanical'),
(3,'Civil'),
(4,'Electrical'),
(5,'IT'),
(6,'AI'),
(7,'Data Science'),
(8,'Chemical'),
(9,'Automobile'),
(10,'Electronics');

INSERT INTO Students VALUES
(1,'Amit','2002-01-01','Male','amit@gmail.com','9876543210','Surat','2022-06-01',1),
(2,'Riya','2002-02-02','Female','riya@gmail.com','9876543211','Delhi','2022-06-01',1),
(3,'Rahul','2002-03-03','Male','rahul@gmail.com','9876543212','Mumbai','2022-06-01',2),
(4,'Sneha','2002-04-04','Female','sneha@gmail.com','9876543213','Pune','2022-06-01',3),
(5,'Karan','2002-05-05','Male','karan@gmail.com','9876543214','Surat','2022-06-01',1),
(6,'Neha','2002-06-06','Female','neha@gmail.com','9876543215','Delhi','2022-06-01',2),
(7,'Vikas','2002-07-07','Male','vikas@gmail.com','9876543216','Mumbai','2022-06-01',1),
(8,'Pooja','2002-08-08','Female','pooja@gmail.com','9876543217','Surat','2022-06-01',4),
(9,'Arjun','2002-09-09','Male','arjun@gmail.com','9876543218','Delhi','2022-06-01',1),
(10,'Meera','2002-10-10','Female','meera@gmail.com','9876543219','Pune','2022-06-01',3);

INSERT INTO Faculty VALUES
(1,'Dr Sharma','sharma@gmail.com','9001',1),
(2,'Dr Patel','patel@gmail.com','9002',2),
(3,'Dr Khan','khan@gmail.com','9003',3),
(4,'Dr Mehta','mehta@gmail.com','9004',4),
(5,'Dr Rao','rao@gmail.com','9005',5),
(6,'Dr Singh','singh@gmail.com','9006',6),
(7,'Dr Das','das@gmail.com','9007',7),
(8,'Dr Iyer','iyer@gmail.com','9008',8),
(9,'Dr Verma','verma@gmail.com','9009',9),
(10,'Dr Joshi','joshi@gmail.com','9010',10);


INSERT INTO Courses VALUES
(1,'DBMS',1),
(2,'Thermodynamics',2),
(3,'Structures',3),
(4,'Circuits',4),
(5,'AI Basics',5),
(6,'ML',6),
(7,'Data Mining',7),
(8,'Chemistry',8),
(9,'Automobile Engg',9),
(10,'Electronics',10);

INSERT INTO Enrollments VALUES
(1,1,1,'2022-07-01'),
(2,2,2,'2022-07-01'),
(3,3,3,'2022-07-01'),
(4,4,4,'2022-07-01'),
(5,5,5,'2022-07-01'),
(6,6,6,'2022-07-01'),
(7,7,7,'2022-07-01'),
(8,8,8,'2022-07-01'),
(9,9,9,'2022-07-01'),
(10,10,10,'2022-07-01');

INSERT INTO Attendance VALUES
(1,1,1,'2022-07-02','Present'),
(2,2,2,'2022-07-02','Absent'),
(3,3,3,'2022-07-02','Present'),
(4,4,4,'2022-07-02','Late'),
(5,5,5,'2022-07-02','Present'),
(6,6,6,'2022-07-02','Absent'),
(7,7,7,'2022-07-02','Present'),
(8,8,8,'2022-07-02','Late'),
(9,9,9,'2022-07-02','Present'),
(10,10,10,'2022-07-02','Absent');

INSERT INTO Grades VALUES
(1,1,1,85,'A'),
(2,2,2,75,'B'),
(3,3,3,65,'C'),
(4,4,4,55,'D'),
(5,5,5,95,'A'),
(6,6,6,45,'D'),
(7,7,7,88,'A'),
(8,8,8,70,'B'),
(9,9,9,92,'A'),
(10,10,10,60,'C');

-- crud operations

INSERT INTO Students VALUES
(11,'Rohit','2003-01-01','Male',NULL,'9999999999','Surat','2023-06-01',1);

UPDATE Students
SET phone_number = '8888888888'
WHERE student_id = 1;

DELETE FROM Students
WHERE student_id = 11;

--SQL clauses (WHERE, HAVING, LIMIT)

--Students in Computer Science

SELECT s.*
FROM Students s
JOIN Departments d ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';

--Top 10 highest scoring students

SELECT * FROM Grades
ORDER BY marks_obtained DESC
LIMIT 10;

--Attendance below 75%

SELECT student_id,
COUNT(CASE WHEN status='Present' THEN 1 END)*100/COUNT(*) AS attendance_percentage
FROM Attendance
GROUP BY student_id
HAVING COUNT(CASE WHEN status='Present' THEN 1 END)*100/COUNT(*) < 75;

-- 3. SQL Operators (AND, OR, NOT)

--Below 50% AND failing (<50 marks)

SELECT g.student_id
FROM Grades g
WHERE marks_obtained < 50;

--Marks >90 OR perfect attendance

SELECT DISTINCT s.student_id
FROM Students s
LEFT JOIN Grades g ON s.student_id = g.student_id
LEFT JOIN Attendance a ON s.student_id = a.student_id
WHERE g.marks_obtained > 90 OR a.status = 'Present';

-- Faculty NOT assigned to any course

SELECT * FROM Faculty
WHERE faculty_id NOT IN (SELECT faculty_id FROM Courses);

-- 4. ORDER BY & GROUP BY

--Alphabetical students

SELECT * FROM Students
ORDER BY name;

-- Count students per department

SELECT department_id, COUNT(*) AS total_students
FROM Students
GROUP BY department_id;

--Average marks per course

SELECT course_id, AVG(marks_obtained) AS avg_marks
FROM Grades
GROUP BY course_id;

--5. Aggregate Functions

--Average attendance

SELECT AVG(att_count) 
FROM (
  SELECT COUNT(*) AS att_count
  FROM Attendance
  WHERE status='Present'
  GROUP BY student_id
);

--Highest & lowest marks per course

SELECT course_id,
MAX(marks_obtained) AS highest,
MIN(marks_obtained) AS lowest
FROM Grades
GROUP BY course_id;

-- Total students per department

SELECT department_id, COUNT(*) 
FROM Students
GROUP BY department_id;

--6. Keys (Already done)

--UNIQUE(student_id, course_id)
--FOREIGN KEYS already applied

-- 7. JOINS

-- INNER JOIN (student + department)

SELECT s.name, d.department_name
FROM Students s
INNER JOIN Departments d
ON s.department_id = d.department_id;

-- LEFT JOIN (students not enrolled)

SELECT s.*
FROM Students s
LEFT JOIN Enrollments e
ON s.student_id = e.student_id
WHERE e.student_id IS NULL;

--RIGHT JOIN (courses without faculty)

SELECT c.*
FROM Faculty f
RIGHT JOIN Courses c
ON f.faculty_id = c.faculty_id
WHERE f.faculty_id IS NULL;

--FULL OUTER JOIN (students without grades)

SELECT s.student_id, g.grade
FROM Students s
LEFT JOIN Grades g ON s.student_id = g.student_id

UNION

SELECT s.student_id, g.grade
FROM Students s
RIGHT JOIN Grades g ON s.student_id = g.student_id;

-- 8. Subqueries

--Marks above average

SELECT *
FROM Grades
WHERE marks_obtained > (SELECT AVG(marks_obtained) FROM Grades);

--courses by experienced faculty (assume experience column not present → skip or add column)

SELECT student_id
FROM Attendance
WHERE status='Absent'
GROUP BY student_id
HAVING COUNT(*) > 10;

--9. Date Functions

--Extract month

SELECT MONTH(attendance_date) AS month
FROM Attendance;

--Years since admission

SELECT student_id,
YEAR(CURDATE()) - YEAR(admission_date) AS years
FROM Students;

--Format date

SELECT DATE_FORMAT(attendance_date,'%d-%m-%Y')
FROM Attendance;

--10 String Functions

-- Uppercase faculty names

SELECT UPPER(name) FROM Faculty;

-- Trim student names

SELECT TRIM(name) FROM Students;

--Replace NULL emails

SELECT IFNULL(email,'Email Not Provided')
FROM Students;

--11. Window Functions

--Rank students

SELECT student_id, marks_obtained,
RANK() OVER (ORDER BY marks_obtained DESC) AS rank_no
FROM Grades;

--Cumulative attendance

SELECT student_id,
COUNT(*) OVER (PARTITION BY student_id) AS total_attendance
FROM Attendance;

--Running total per month

SELECT MONTH(enrollment_date) AS month,
COUNT(*) OVER (ORDER BY MONTH(enrollment_date)) AS running_total
FROM Enrollments;

--12. CASE Expressions

--Student performance

SELECT student_id, marks_obtained,
CASE
  WHEN marks_obtained > 90 THEN 'Excellent'
  WHEN marks_obtained BETWEEN 75 AND 90 THEN 'Good'
  ELSE 'Needs Improvement'
END AS performance
FROM Grades;

--Attendance category

SELECT student_id,
CASE
  WHEN COUNT(CASE WHEN status='Present' THEN 1 END)*100/COUNT(*) > 80 THEN 'Regular'
  WHEN COUNT(CASE WHEN status='Present' THEN 1 END)*100/COUNT(*) BETWEEN 50 AND 80 THEN 'Irregular'
  ELSE 'Defaulter'
END AS category
FROM Attendance
GROUP BY student_id;