use trendytech;
CREATE TABLE Sales (
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    sale_amount INT
);
INSERT INTO Sales VALUES(1,'Rahul','IT',5000),(1,'Rahul','IT',3000),(2,'Ankit','IT',7000),
(3,'Priya','HR',4000),(3,'Priya','HR',2000),(4,'Ravi','HR',9000),(5,'Sneha','Finance',6000),
(6,'Amit','Finance',8000);

WITH TotalSales AS 
    (SELECT emp_id,emp_name,department,SUM(sale_amount) AS total_sales FROM Sales GROUP BY emp_id, emp_name, department)
SELECT *,RANK() OVER (PARTITION BY department ORDER BY total_sales DESC) AS dept_rank FROM TotalSales;