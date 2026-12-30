INSERT INTO employees
(employee_name, age, department, city, salary)
VALUES
('Rahul Sharma', 25, 'IT', 'Mumbai', 45000.00),
('Priya Patel', 28, 'HR', 'Pune', 38000.00),
('Amit Verma', 30, 'Finance', 'Nashik', 55000.00),
('Sneha Kulkarni', 24, 'IT', 'Pune', 42000.00),
('Rohan Deshmukh', 32, 'Marketing', 'Mumbai', 60000.00),
('Neha Joshi', 27, 'HR', 'Nashik', 35000.00),
('Vikas Singh', 35, 'IT', 'Bangalore', 75000.00),
('Pooja Mehta', 26, 'Finance', 'Pune', 48000.00),
('Karan Shah', 29, 'Sales', 'Mumbai', 52000.00),
('Anjali Patil', 23, 'Marketing', 'Nashik', 32000.00),
('Suresh Yadav', 40, 'IT', 'Hyderabad', 85000.00),
('Kavita Rao', 31, 'Finance', 'Bangalore', 65000.00),
('Akash More', 22, 'Sales', 'Pune', 30000.00),
('Meera Nair', 34, 'HR', 'Mumbai', 58000.00),
('Nikhil Gupta', 28, 'IT', 'Delhi', 62000.00);

-- Question 1: Display all columns and all records from the employees table.
SELECT * FROM employees;

-- Display only these three columns from the employees table:
-- 1. employee_name
-- 2. department
-- 3. salary
SELECT employee_name, deaprtment, salary from employees;

-- Display all unique department names from the employees table.
SELECT DISTINCT department 
FROM employees;

-- DISTINCT with multiple columns
-- Display unique combinations of department and city from the employees table.
SELECT DISTINCT department, city 
FROM employees; 

-- Task 5 – Column Aliases (AS)
-- Display the following columns with custom headings:
-- - employee_name as Employee
-- - department as Department_Name
-- - salary as Monthly_Salary
SELECT
    employee_name AS Employee,
    department AS department_name,
    salary AS monthly_salary
FROM employees;

-- Task 6 – WHERE clause
-- Display all employees whose salary is greater than 40,000.
SELECT * FROM employees
WHERE salary > 40000;

-- Task 7 – Comparison operators
-- Display employees whose salary is less than or equal to 30,000.
SELECT * FROM employees
WHERE salary <= 30000;

-- Task 8 – AND operator
-- Display employees who satisfy both conditions:
-- 1. Department is 'IT'.
-- 2. Salary is greater than ₹40,000.
SELECT * FROM employees
where department = 'IT' AND salary > 40000

-- Task 9 – OR operator
-- Display employees who satisfy at least one of these conditions:
-- 1. Department is 'HR'.
-- 2. City is 'Pune'.
SELECT * FROM employees
where department = 'HR' OR city = 'Pune'

-- Task 10 – NOT operator
-- Display all employees who do not belong to the IT department.
SELECT * FROM employees
WHERE department != 'IT';

-- Task 11 – BETWEEN operator
-- Display employees whose salary is between ₹30,000 and ₹60,000, including both boundary values.
-- Hint: Use BETWEEN.
SELECT * FROM employees
WHERE salary BETWEEN 30000 AND 60000;

-- Task 12 – NOT BETWEEN
-- Display employees whose salary is outside the range of ₹30,000 to ₹60,000.
SELECT * FROM employees
WHERE salary NOT BETWEEN 30000 AND 60000;

-- Display employees who belong to any of these three departments:
-- - IT
-- - HR
-- - Finance
SELECT * FROm employees
WHERE department IN ('IT', 'HR', 'Finance');

-- Display all employees who do not belong to IT, HR, or Finance departments.
SELECT * FROm employees
WHERE department NOT IN ('IT', 'HR', 'Finance');


-- Display employees whose names start with the letter 'A'.
-- Hint: Use LIKE with the % wildcard.
-- Remember:
-- - 'A%' → Starts with A.
-- - '%A' → Ends with A.
-- - '%A%' → Contains A.
SELECT * FROM employees
WHERE employee_name LIKE 'A%';

-- Display employees whose names end with the letter 'a'.
SELECT employee_name FROM employees
WHERE employee_name LIKE '%a';

-- Display employees whose names start with the letter 'a', regardless of whether the letter is uppercase or lowercase.
-- Hint: PostgreSQL supports ILIKE for case-insensitive pattern matching.
SELECT employee_name FROM employees
WHERE employee_name ILIKE 'a%';


-- Display all employees whose department value is NULL (missing).
SELECT * FROM employees
WHERE department IS NULL;

-- Task 19 – IS NOT NULL
-- Display all employees whose department value is not NULL.
SELECT * FROM employees
WHERE department IS NOT NULL;

-- Task 20 – ORDER BY (Ascending)
-- Display all employees and sort them by their salary from lowest to highest.
SELECT * FROM employees
ORDER BY salary ASC


