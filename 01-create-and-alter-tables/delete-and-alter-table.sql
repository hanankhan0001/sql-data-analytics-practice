-- DELETE rows and ALTER a table (drop a column)
-- (names below are fake sample data)

CREATE TABLE employee2(
    employee_id int primary key,
    name Varchar(100) Not Null,
    position Varchar(50),
    Department Varchar(50),
    Hire_Date Date,
    salary Numeric(10,2)
);

Select * From employee2;

Insert into employee2(employee_id, name, position, department, hire_date, salary)
values (101, 'Employee A', 'Data Analyst',     'Data Science',  '2022-05-15', 135000.00),
       (102, 'Employee B', 'AI engineer',      'Data Science',  '2023-06-13', 137000.00),
       (103, 'Employee C', 'Public Health',    'Public Health', '2021-07-15',  80000.00),
       (104, 'Employee D', 'Business Analyst', 'Data Science',  '2024-02-11', 123000.00),
       (105, 'Employee E', 'Cyber security',   'cyber',         '2020-06-13', 145000.00);

-- delete every row in the 'cyber' department
delete from employee2 where department = 'cyber';

-- remove the salary column
Alter table employee2 drop salary;

Select * From employee2;
