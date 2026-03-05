use trendytech;
CREATE TABLE Students(
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    department VARCHAR(50),
    marks INT,
    age INT
);
INSERT INTO Students VALUES (1,'Rahul','CSE',85,20);
INSERT INTO Students VALUES (2,'Ankit','ECE',78,21);
INSERT INTO Students VALUES (3,'Priya','CSE',92,19);
INSERT INTO Students VALUES (4,'Ravi','EEE',67,22);
INSERT INTO Students VALUES (5,'Sneha','CSE',74,20);
SELECT * FROM Students;
SELECT * FROM Students WHERE marks > 75;
SELECT department, AVG(marks) AS avg_marks FROM Students GROUP BY department;
SELECT department, AVG(marks) AS avg_marks FROM Students GROUP BY department HAVING AVG(marks) > 80;
SET SQL_SAFE_UPDATES = 0; #To turn Off Safe Update Mode
UPDATE Students SET marks = 90 WHERE student_name = 'Rahul';
DELETE FROM Students WHERE student_id = 4;
SELECT * FROM Students;
