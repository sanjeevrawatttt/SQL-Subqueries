create database company_new;

use company_new;

CREATE TABLE employees
(emp_id INT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
department_id char(10),
salary DECIMAL(10));

INSERT INTO employees (emp_id, name, department_id, salary)
VALUES
(101, 'Abhishek','D01', 62000),
(102, 'Shubham','D01', 58000),
(103, 'Priya','D02', 67000),
(104, 'Rohit','D02', 64000),
(105, 'Neha','D03', 72000),
(106, 'Aman','D03', 55000),
(107, 'Ravi','D04', 60000),
(108, 'Sneha','D04', 75000),
(109, 'Kiran','D05', 70000),
(110, 'Tanuja','D05', 65000);

select * from employees;

CREATE TABLE Department (
    department_id char(30),
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100));
    
INSERT INTO Department (department_id, department_name, location)
VALUES
('D01', 'Sales', 'Mumbai'),
('D02', 'Marketing','Delhi'),
('D03', 'Finance', 'Pune'),
('D04', 'HR','Bengaluru'),
('D05', 'IT','Hyderabad');

select * from department;

CREATE TABLE Sales
(sale_id INT AUTO_INCREMENT PRIMARY KEY,
emp_id int,
sale_amount DECIMAL(10),
sale_date DATE);

INSERT INTO Sales (sale_id, emp_id, sale_amount, sale_date)
VALUES
(201, 101, 4500, '2025-01-05'),
(202, 102, 7800, '2025-01-10'),
(203, 103, 6700, '2025-01-14'),
(204, 104, 12000, '2025-01-20'),
(205, 105, 9800, '2025-02-02'),
(206, 106, 10500, '2025-02-05'),
(207, 107, 3200, '2025-02-09'),
(208, 108, 5100, '2025-02-15'),
(209, 109, 3900, '2025-02-20'),
(210, 110, 7200, '2025-03-01');

select * from sales;

## Basic level

-- Question 1 : Retrieve the names of employees who earn more than the average salary of all employees.
-- Answer 1 :
select emp_id,name,salary from employees
where salary >= (select avg(salary) from employees);

-- Question 2 : Find the employees who belong to the department with the highest average salary.
-- Answer 2 :
select department_id, Avg(salary) as Avg_salary from employees
group by department_id
order by avg_salary desc;

-- Question 3 : List all employees who have made at least one sale.
-- Answer 3 :
SELECT name, emp_id, department_id, salary
FROM employees
WHERE emp_id IN (SELECT emp_id FROM Sales);

-- Question 4 : Find the employee with the highest sale amount.
-- Answer 4 :
SELECT emp_id, name FROM employees
WHERE emp_id = (SELECT emp_id FROM Sales
WHERE sale_amount = (SELECT MAX(sale_amount) FROM Sales));

-- Question 5 : Retrieve the names of employees whose salaries are higher than Shubham’s salary.
-- Answer 5 :
select emp_id, name, salary from employees
where salary > (select salary from employees
where name = 'shubham');

## Intermediate Level

-- Question 1 : Find employees who work in the same department as Abhishek.
-- Answer 1 :
select emp_id, name, department_id from employees
where department_id = (select department_id from employees
where name = "abhishek");

-- Question 2 : List departments that have at least one employee earning more than ₹60,000.
-- Answer 2 :
select department_id,department_name from department
where department_id in ( select department_id from employees
where salary > 60000);

-- Question 3 : Find the department name of the employee who made the highest sale.
-- Answer 3 :

select department_name from department
where department_id = (SELECT department_id FROM employees
WHERE emp_id = (SELECT emp_id FROM Sales
WHERE sale_amount = (SELECT MAX(sale_amount) FROM Sales)));

-- Question 4 : Retrieve employees who have made sales greater than the average sale amount.

select avg(sale_amount) from sales;

select emp_id,name from employees
where emp_id in (select emp_id from sales
where sale_amount > (select avg(sale_amount) from sales));

-- Question 5 : Find the total sales made by employees who earn more than the average salary.
-- Answer 5 :
select sum(sale_amount) from sales
where emp_id in (select emp_id from employees
where salary > (select avg(salary) from employees));

## Adavanced level

-- Question 1 : Find employees who have not made any sales.
-- Answer 1 :
select emp_id, name from employees
where emp_id not in (select distinct emp_id from sales);

-- Question 2 : List departments where the average salary is above ₹55,000.
-- Answer 2 :
select department_id, department_name from department
where department_id in (select department_id from employees
group by department_id
having avg(salary) > 55000);

-- Question 3 : Retrieve department names where the total sales exceed ₹10,000.
-- Answer 3 :

select department_id,department_name from department
where department_id in (select department_id from employees
join sales on employees.emp_id = sales.emp_id
group by department_id
having sum(sale_amount) > 10000);

-- Question 4 : Find the employee who has made the second-highest sale.
-- Answer 4 :

select emp_id,name from employees
where emp_id = (select emp_id from sales
where sale_amount = (select max(sale_amount) from sales
where sale_amount > (select max(sale_amount) from sales)));

-- Question 5 : Retrieve the names of employees whose salary is greater than the highest sale amount recorded.
-- Answer 5 :
SELECT name FROM employees
WHERE salary > (SELECT MAX(sale_amount)FROM sales);
