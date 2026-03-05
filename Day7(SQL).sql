Use trendytech;
#Day7(1,3)
-- Like when we use Primary_key to search the data it will easy , but when we use other colums we need to scan the table (it takes lot of time )
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
INSERT INTO Employees VALUES(1,'Rahul','IT',50000),(2,'Ankit','HR',45000),(3,'Priya','IT',60000),
(4,'Ravi','Finance',55000),(5,'Sneha','IT',70000);
EXPLAIN SELECT *  FROM Employees WHERE salary < 40000;

EXPLAIN SELECT * FROM Employees WHERE emp_id=4;

#Day7(2)
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    marks INT
);
INSERT INTO Students VALUES(1,'Rahul',85),(2,'Ankit',72),
(3,'Priya',91),(4,'Ravi',65),(5,'Sneha',88);
SELECT * FROM Students WHERE marks > 80;
EXPLAIN SELECT * FROM Students WHERE marks > 80;

-- To make it less time /Fast
CREATE INDEX idx_marks ON Students(marks);
select * from students;
EXPLAIN SELECT * FROM Students WHERE marks > 80;





