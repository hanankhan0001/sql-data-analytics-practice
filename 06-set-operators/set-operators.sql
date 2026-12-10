-- Set operators: UNION, UNION ALL, INTERSECT, EXCEPT
-- Two tables of students (2023 and 2024). Names are fake sample data.

create table student_2023(
    Student_id Int Primary key,
    Student_name varchar(100),
    Course varchar(100)
);

insert into student_2023(student_id, Student_name, Course)
values (1, 'Student A', 'Computer Science'),
       (2, 'Student B', 'MIS'),
       (3, 'Student C', 'Cyber Security'),
       (4, 'Student D', 'Public Health'),
       (5, 'Student E', 'Computer Science');

select * from student_2023;

create table student_2024(
    Student_id Int Primary key,
    Student_name varchar(100),
    Course varchar(100)
);

insert into student_2024(student_id, Student_name, Course)
values (1, 'Student A', 'Computer Science'),
       (2, 'Student B', 'MIS'),
       (6, 'Student F', 'MIS'),
       (7, 'Student G', 'Nursing'),
       (8, 'Student H', 'Public Administration');

select * from student_2024;

-- UNION: combine results, remove duplicates
select student_id, student_name from student_2023
union
select student_id, student_name from student_2024;

-- UNION ALL: combine results, keep the duplicates as well
select student_id, student_name from student_2023
union all
select student_id, student_name from student_2024;

-- INTERSECT: only the rows that appear in both
select student_id, student_name from student_2023
intersect
select student_id, student_name from student_2024;

-- EXCEPT: rows that are in the first table but not in the second
select student_id, student_name from student_2023
except
select student_id, student_name from student_2024;
