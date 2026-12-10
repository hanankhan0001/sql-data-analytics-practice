-- Creating a table: users
-- Practice table with 5 columns, a primary key, a NOT NULL rule and a default value.

create table users (
    user_id int primary key,
    name varchar(50) not null,
    email varchar(100),
    age int,
    created_at timestamp default current_timestamp   -- fills itself with the time of the insert
);

-- Sample rows (fake data)
insert into users (user_id, name, email, age)
values (1, 'Test User A', 'user.a@example.com', 25),
       (2, 'Test User B', 'user.b@example.com', 30),
       (3, 'Test User C', 'user.c@example.com', 22);

select * from users;
