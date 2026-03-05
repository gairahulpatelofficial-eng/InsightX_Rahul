#Day5(1)
use trendytech;
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    hire_date DATE
);
INSERT INTO Employees VALUES (1,'Rahul','IT','2023-01-10'),(2,'Ankit','HR','2022-03-15'),(3,'Priya','IT','2023-07-20'),(4,'Ravi','Finance','2021-05-18'),(5,'Sneha','IT','2022-11-25');
SELECT department, COUNT(emp_id) AS total_employees FROM Employees GROUP BY department;

#Day5(2)
SELECT * FROM Employees WHERE (department = 'IT' AND hire_date BETWEEN '2022-01-01' AND '2023-12-31') OR emp_name LIKE 'R%';

#Day5(3)
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
INSERT INTO Departments VALUES (1,'IT'),(2,'HR'),(3,'Finance');
CREATE TABLE Employees2 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT
);
INSERT INTO Employees2 VALUES (1,'Rahul',1),(2,'Ankit',2),(3,'Priya',1),(4,'Ravi',3),(5,'Sneha',1);
SELECT Employees2.emp_name, Departments.dept_name FROM Employees2 INNER JOIN Departments  ON Employees2.dept_id = Departments.dept_id ORDER BY Employees2.emp_name LIMIT 3;


