CREATE DATABASE gaurav_db;
USE gaurav_db;
CREATE TABLE Employees(
EmpID INT PRIMARY KEY,
EmpName VARCHAR(50),
Department VARCHAR(50),
City VARCHAR(50),
Salary int,
HireDate date
);
INSERT INTO Employees VALUES
(101,'Rahul Mehta','Sales','Delhi',55000,'2020-04-12'),
(102,'Priya Mishra','HR','Mumbai',62000,'2019-09-25'),
(103,'Aman Singh','IT','Bengluru',72000,'2021-03-10'),
(104,'Neha Patel','Sales','Delhi',48000,'2022-01-14'),
(105,'Karan Joshi','Marketing','Pune',45000,'2018-07-22'),
(106,'Divya Nair','IT','Chennai',81000,'2019-12-11'),
(107,'Raj kumar','HR','Delhi',60000,'2020-05-28'),
(108,'Simran kaur','Finance','Mumbai',58000,'2021-08-03'),
(109,'Arjun Reddy','IT','Hyderabad',70000,'2022-02-18'),
(110,'Anjali Das','Sales','Kolkata',51000,'2023-01-15');
SELECT*FROM Employees;
SELECT*FROM Employees
WHERE Department IN('IT','HR');
-- Q2:Retrieve employees whose department is in sales
-- 'IT', or Finance
SELECT*FROM Employees
WHERE Department IN('Sales','IT','Finance');
-- Q3:Displays employees Whose salary is between 
-- 50000 and 70000
SELECT*FROM Employees
WHERE salary BETWEEN 50000 AND 70000;
-- Q4:List employees Whose names start with the letter
-- 'A'
SELECT*FROM Employees
WHERE EmpName LIKE'A%';
-- Q5:Find employees Whose names contain the substring
-- 'an'
SELECT*FROM Employees
WHERE EmpName LIKE'%an%';
-- Q6:Show employees who are from 'Delhi' or 'mumbai'
-- AND earn more than 55000
SELECT*FROM Employees
WHERE City IN ('Delhi','Mumbai')
AND Salary>55000;
-- Q7:Displays Employees who are not in the hr 
-- Department
SELECT*FROM Employees
WHERE Department !='HR';
-- Q8:Find employees hired between 2019 and 2022
-- ordered by hire date (oldest first)
SELECT*FROM Employees
WHERE HireDate BETWEEN '2019-01-01' AND '2022-12-31'
ORDER BY HireDate ASC;
-- Q9:Find the employees (s) with the highest
-- Salary
SELECT*FROM Employees
WHERE Salary = (SELECT MAX(Salary)FROM Employees);
-- Q10: Find employees Whose salary is above the
-- average salary
SELECT*FROM Employees
WHERE Salary>(SELECT AVG(salary)FROM Employees);




