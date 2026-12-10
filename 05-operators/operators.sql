-- Operators: arithmetic, comparison, logical, BETWEEN / LIKE / IN, IS NULL, ORDER BY, LIMIT, COUNT(DISTINCT)
-- Uses the employee3 table, loaded from the course's employee_data.csv (the CSV is not included in this repo).

select * from employee3;

select first_name, salary, (salary*0.10) As bonus from employee3;

--calculate new salary

select first_name, last_name, salary,
(salary * 12) as Yearly_salary,
(salary * 0.05) as incriment_salary,
(salary + salary * 0.05) As new_salary

from employee3;

-- Comparisom operator 
select * from employee3 
where age = 30;


select * from employee3

where age != 30;


select first_name, last_name, salary from employee3
where salary > 50000;

-- Logical Operators

select first_name, last_name, salary, age from employee3
where salary >= 50000 and age >= 34;

select first_name, last_name, salary, age from employee3
where salary <= 50000 or age <= 34;

select first_name, last_name, salary, age , department from employee3
where Not (department = 'IT');


---- Between, Like and In operator

select first_name, last_name, salary, age , department from employee3
where Salary between 40000 and 60000;



select first_name, last_name, salary, age , email from employee3
where email like  '%@gmail.com';


select first_name, last_name, salary, age , department from employee3
where department in ('Finance', 'Marketing', 'IT');

---- Other Operators
-- is null


select first_name, last_name, salary, email from employee3
where email is NUll;

-- Order by Operator

select first_name, last_name, salary, age , department from employee3
order by Salary ASC;

-- Retrieve top 5 employes

select first_name, last_name, salary, age , department from employee3 order by salary Desc
limit 5;


-- Retrive the list of Unique requirements

select count (distinct department) as Unique_department_Count from employee3;

