CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    age INT,
    department VARCHAR(50),
    city VARCHAR(50),
    salary NUMERIC(10,2)
);

SELECT * FROm employees;

INSERT INTO employees(employee_name, age, department, city, salary)
VALUES
('Rahul', 22, 'computer', 'Nashik', 25000);

INSERT INTO employees
(employee_name, age, department, city, salary)
VALUES
('Amit', 24, 'Mechanical', 'Pune', 30000),
('Priya', 23, 'IT', 'Mumbai', 35000),
('Sneha', 22, 'HR', 'Nashik', 28000);


INSERT INTO employees VALUES
(10, 'Karan', 25, 'Finance', 'Pune', 40000);

INSERT INTO employees(employee_name, department, city) VALUES
('Priya', 'IT', 'Mumbai');

CREATE TABLE it_employees (
    employee_id INT,
    employee_name VARCHAR(100),
    city VARCHAR(50),
    salary NUMERIC(10,2)
);

INSERT INTO it_employees(employee_id, employee_name, city, salary) 
SELECT employee_id, employee_name, city, salary
FROM employees
WHERE department = 'IT'

SELECT * FROM it_employees;

INSERT INTO employees(employee_name, age, department, city, salary) 
VALUES
('Rohan', 26, 'data science', 'pune', 26000)
RETURNING *;


UPDATE employees 
SET salary = 50000
WHERE employee_id = 7
RETURNING *;

SELECT * FROM employees
WHERE employee_name = 'Rohan';

SELECT * FROM employees;

UPDATE employees
SET department = 'Finance',
    city = 'pune',
    Salary = 40000
WHERE employee_name = 'Priya';

UPDATE employees
SET salary= salary * 1.10
WHERE department = 'computer';


UPDATE employees
SET salary = salary * 1.05
WHERE department = 'HR'
RETURNING * 

SELECT * FROM employees
WHERE employee_id = 10;

INSERT INTO employees(employee_id, employee_name, age, department, city, salary)
VALUES (10, 'Durgesh', 21, 'computer', 'Nashik', 25000);


INSERT INTO employees(employee_id, employee_name, age, department, city, salary)
VALUES (10, 'Durgesh', 21, 'computer', 'Nashik', 20000);

SELECT * FROM employees;

DELETE FROM employees
WHERE employee_id = 10;

DELETE FROM employees
WHERE salary < 25000
RETURNING *;

DELETE FROM employees
WHERE department = 'HR' AND city = 'Nashik'
RETURNING *;

INSERT INTO employees(employee_name, age, department, city, salary)
VALUES
('Anjali', 24,  'IT',  'Pune', 35000 )

UPDATE employees
SET salary = salary * 1.105
WHERE employee_name = 'Anjali';

DELETE FROM employees
WHERE age < 60; 

