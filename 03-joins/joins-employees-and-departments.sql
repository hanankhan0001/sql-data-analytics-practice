-- JOINs: employees3 and departments
-- Special cases in the data: Simran has no department (NULL), and department 104 (HR) has no employees.

create table Employees3 (
    employee_id serial primary key,
    first_name varchar(50),
    last_name varchar(50),
    department_id int
);

insert into Employees3 (first_name, last_name, department_id)
values ('Rahul', 'Sharma', 101),
       ('Priya', 'Mehta', 102),
       ('Ankit', 'Verma', 103),
       ('Simran', 'Kaur', null),
       ('Aman', 'Singh', 101);

create table Departments (
    department_id int primary key,
    department_name varchar(50)
);

insert into Departments (department_id, department_name)
values (101, 'Sales'), (102, 'Marketing'), (103, 'IT'), (104, 'HR');

-- INNER JOIN: only rows that match on both sides (4 rows, no Simran, no HR)
select e.first_name, e.last_name, d.department_name
from employees3 e
inner join departments d
    on e.department_id = d.department_id;

-- LEFT JOIN: every employee, even without a department (5 rows, Simran has NULL)
select e.first_name, e.last_name, d.department_name
from employees3 e
left join departments d
    on e.department_id = d.department_id;

-- RIGHT JOIN: every department, even without employees (5 rows, HR has NULL names)
select e.first_name, e.last_name, d.department_name
from employees3 e
right join departments d
    on e.department_id = d.department_id;

-- FULL JOIN: everything from both sides (6 rows, Simran and HR both appear)
select e.first_name, e.last_name, d.department_name
from employees3 e
full join departments d
    on e.department_id = d.department_id;
