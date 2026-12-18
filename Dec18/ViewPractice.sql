CREATE DATABASE View_practice;
USE View_practice;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    City VARCHAR(50),
    Department VARCHAR(30),
    Marks INT,
    Fees INT
);

INSERT INTO Students VALUES
(1, 'Rahul', 21, 'Male', 'Pune', 'CSE', 85, 50000),
(2, 'Priya', 22, 'Female', 'Mumbai', 'IT', 90, 55000),
(3, 'Amit', 20, 'Male', 'Kolhapur', 'CSE', 75, 45000),
(4, 'Sneha', 21, 'Female', 'Pune', 'ENTC', 88, 50000),
(5, 'Rohit', 23, 'Male', 'Nashik', 'IT', 65, 40000),
(6, 'Neha', 22, 'Female', 'Kolhapur', 'CSE', 95, 60000),
(7, 'Karan', 20, 'Male', 'Mumbai', 'MECH', 70, 45000),
(8, 'Pooja', 21, 'Female', 'Pune', 'IT', 82, 52000),
(9, 'Akash', 23, 'Male', 'Satara', 'ENTC', 78, 48000),
(10, 'Anjali', 22, 'Female', 'Kolhapur', 'CSE', 92, 58000);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    StudentID INT,
    CourseName VARCHAR(50),
    Duration INT
);

INSERT INTO Courses VALUES
(101, 1, 'Python', 6),
(102, 2, 'Java', 5),
(103, 3, 'SQL', 3),
(104, 5, 'Python', 6),
(105, 6, 'Java', 5),
(106, 8, 'Web Development', 4),
(107, 11, 'SQL', 3);

CREATE VIEW TopStudents AS
SELECT StudentID, Name, Marks
FROM Students
WHERE Marks > 80;

SELECT * FROM TopStudents;

UPDATE TopStudents SET Marks = 98 WHERE StudentID = 1;
SELECT * FROM TopStudents;

SELECT * FROM TopStudents WHERE Marks > 90;

INSERT INTO TopStudents VALUES (11, 'Varsha', 95);
SELECT * FROM TopStudents;

UPDATE TopStudents
SET Marks = Marks + 5
WHERE StudentID > 0;
SELECT * FROM TopStudents;

DELETE FROM TopStudents WHERE StudentID = 5;
SELECT * FROM TopStudents;

SHOW CREATE VIEW TopStudents;

CREATE OR REPLACE VIEW TopStudents AS
SELECT StudentID, Name, Marks
FROM Students
WHERE Marks > 90;
SELECT * FROM TopStudents;

DROP VIEW TopStudents;