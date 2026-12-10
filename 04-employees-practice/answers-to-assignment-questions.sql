-- Assignment questions on the employees table (Q1 - Q4)

-- Drop the table if it already exists
DROP TABLE IF EXISTS employees;

-- Create the employees table
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10, 2) CHECK (salary > 0),
    joining_date DATE NOT NULL,
    age INT CHECK (age >= 18)
);

-- Insert data into employees table
INSERT INTO employees (first_name, last_name, department, salary, joining_date, age) VALUES
('Amit', 'Sharma', 'IT', 60000.00, '2022-05-01', 29),
('Neha', 'Patel', 'HR', 55000.00, '2021-08-15', 32),
('Ravi', 'Kumar', 'Finance', 70000.00, '2020-03-10', 35),
('Anjali', 'Verma', 'IT', 65000.00, '2019-11-22', 28),
('Suresh', 'Reddy', 'Operations', 50000.00, '2023-01-10', 26);

SELECT * FROM employees;

-- Q1: Retrieve all employees' first_name and their departments.
select first_name, department from employees;

-- Q2: Update the salary of all employees in the 'IT' department by increasing it by 10%.
update employees set salary = salary + (salary * 0.1) where department = 'IT';

-- Q3: Delete all employees who are older than 34 years.
delete from employees where age > 34;

-- Q4: Add a new column email_id to the employees table.
alter table employees add column if not exists email_id varchar(50);

select * from employees;
