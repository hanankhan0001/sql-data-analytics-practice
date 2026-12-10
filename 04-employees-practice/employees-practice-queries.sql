-- Practice queries on the employees table (sample data from the course)
-- Topics: ORDER BY, GROUP BY with AVG and COUNT, date filter, UPDATE with string concatenation, window function RANK()
-- NOTE: this file starts with DROP TABLE employees, so run it in a practice database
--       (it replaces any employees table you already have).

-- Setup (added to make the file runnable from scratch)
DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    employee_id int PRIMARY KEY,
    first_name varchar(50),
    last_name varchar(50),
    dept_name varchar(50),
    salary int,
    joining_date date,
    age int,
    email_id varchar(50)
);

INSERT INTO employees (employee_id, first_name, last_name, dept_name, salary, joining_date, age) VALUES
(1, 'Amit',   'Sharma', 'IT',         66000, '2022-05-01', 30),
(2, 'Neha',   'Patel',  'HR',         55000, '2021-08-15', 33),
(4, 'Anjali', 'Verma',  'IT',         71500, '2019-11-22', 29),
(5, 'Suresh', 'Reddy',  'Operations', 50000, '2023-01-10', 27),
(6, 'Raj',    'Singh',  'Marketing',  60000, '2023-09-15', 31);

-- Highest paid first
SELECT * FROM employees ORDER BY salary DESC;

-- Average salary by department (IT should be 68750)
SELECT dept_name, ROUND(AVG(salary), 0) AS avg_salary, COUNT(*) AS headcount
FROM employees
GROUP BY dept_name
ORDER BY avg_salary DESC;

-- Joined in 2023 or later (should return Suresh and Raj)
SELECT first_name, last_name, joining_date
FROM employees
WHERE joining_date >= '2023-01-01';

-- Fill the NULL emails
UPDATE employees
SET email_id = LOWER(first_name || '.' || last_name || '@company.com')
WHERE email_id IS NULL;

-- Rank salaries within each department (window function)
SELECT first_name, dept_name, salary,
       RANK() OVER (PARTITION BY dept_name ORDER BY salary DESC) AS dept_rank
FROM employees;
