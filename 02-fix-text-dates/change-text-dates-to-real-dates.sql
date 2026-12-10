-- Fixing dates that were stored as text in two different styles
-- Style 1: 23-05-2024 (dashes)   Style 2: 2/10/2021 (slashes)   -> both are day / month / year

drop table if exists date_fix_demo;

create table date_fix_demo (
    employee_id int primary key,
    first_name varchar(50),
    joining_date text
);

insert into date_fix_demo (employee_id, first_name, joining_date)
values (1, 'Joshua',    '23-05-2024'),
       (2, 'Christina', '2/10/2021'),
       (3, 'Jonathon',  '30-04-2020'),
       (4, 'Clinton',   '4/4/2021');

select * from date_fix_demo;

-- add a real DATE column next to the text one
alter table date_fix_demo add column joining_date_fixed date;

-- fill it: pick the right format depending on the style of the text
update date_fix_demo
set joining_date_fixed =
    case
        when joining_date like '%-%' then to_date(joining_date, 'DD-MM-YYYY')
        when joining_date like '%/%' then to_date(joining_date, 'DD/MM/YYYY')
    end;

select * from date_fix_demo;
