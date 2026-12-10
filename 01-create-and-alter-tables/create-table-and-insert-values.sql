-- Creating a table with SERIAL (auto-numbering) and inserting several rows at once
-- (names below are fake sample data)

CREATE TABLE employee(
    employee_id serial primary key,
    name Varchar(100) Not Null,
    position Varchar(50),
    Department Varchar(50),
    Hire_Date Date,
    salary Numeric(10,2)
);

Select * From employee;

Insert into employee(name, position, department, hire_date, salary)
values ('Employee A', 'Data Analyst',     'Data Science',  '2022-05-15', 135000.00),
       ('Employee B', 'AI engineer',      'Data Science',  '2023-06-13', 137000.00),
       ('Employee C', 'Public Health',    'Public Health', '2021-07-15',  80000.00),
       ('Employee D', 'Business Analyst', 'Data Science',  '2024-02-11', 123000.00),
       ('Employee E', 'Cyber security',   'cyber',         '2020-06-13', 145000.00);

Select * From employee;
