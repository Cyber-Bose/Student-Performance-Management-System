-- =========================================
-- 🎓 Student Performance Management System
-- Author: Your Name
-- Date: August 2025
-- Description: Simple SQL project to manage academic performance.
-- =========================================

-- 🔹 Step 1: Create Tables

DROP TABLE IF EXISTS Marks;
DROP TABLE IF EXISTS Subjects;
DROP TABLE IF EXISTS Students;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    class VARCHAR(20)
);

CREATE TABLE Subjects (
    subject_id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id)
);

-- 🔹 Step 2: Insert Sample Data

INSERT INTO Students VALUES
(1, 'Alice', 14, 'Female', '8A'),
(2, 'Bob', 15, 'Male', '9A'),
(3, 'Charlie', 13, 'Male', '8A'),
(4, 'Daisy', 14, 'Female', '9B'),
(5, 'Evan', 15, 'Male', '9A');

INSERT INTO Subjects VALUES
(101, 'Math'),
(102, 'Science'),
(103, 'English');

INSERT INTO Marks VALUES
(1, 1, 101, 78), (2, 1, 102, 85), (3, 1, 103, 90),
(4, 2, 101, 45), (5, 2, 102, 52), (6, 2, 103, 30),
(7, 3, 101, 88), (8, 3, 102, 75), (9, 3, 103, 60),
(10, 4, 101, 95), (11, 4, 102, 80), (12, 4, 103, 70),
(13, 5, 101, 55), (14, 5, 102, 62), (15, 5, 103, 58);

-- 🔹 Step 3: Useful Queries

-- 1. 📋 View all students with their marks
SELECT s.name AS Student, sub.name AS Subject, m.marks
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Subjects sub ON m.subject_id = sub.subject_id
ORDER BY s.name;

-- 2. 🏆 Top scorer in each subject
SELECT sub.name AS Subject, s.name AS Topper, m.marks
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Subjects sub ON m.subject_id = sub.subject_id
WHERE m.marks = (
    SELECT MAX(marks)
    FROM Marks m2
    WHERE m2.subject_id = m.subject_id
);

-- 3. ❌ Students who failed (marks < 35)
SELECT DISTINCT s.name AS Student, sub.name AS Subject, m.marks
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Subjects sub ON m.subject_id = sub.subject_id
WHERE m.marks < 35;

-- 4. 📊 Average marks per subject
SELECT sub.name AS Subject, ROUND(AVG(m.marks), 2) AS Average_Marks
FROM Marks m
JOIN Subjects sub ON m.subject_id = sub.subject_id
GROUP BY sub.subject_id;

-- 5. 👨‍🎓 Average marks per student
SELECT s.name AS Student, ROUND(AVG(m.marks), 2) AS Average_Marks
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
GROUP BY s.student_id;

-- 6. 🏫 Class-wise average performance
SELECT s.class AS Class, ROUND(AVG(m.marks), 2) AS Class_Average
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
GROUP BY s.class;
