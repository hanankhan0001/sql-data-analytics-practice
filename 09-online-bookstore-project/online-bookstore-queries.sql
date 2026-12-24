-- Online Bookstore: practice project (PostgreSQL)
-- Three tables: Books, Customers, Orders (500 rows each, sample data from the course; CSV files are not included)

-- Run this line once on its own, then connect to the new database before running the rest
-- CREATE DATABASE OnlineBookstore;

-- Drop old tables first (Orders goes first because it references the other two)
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Books;

-- Create tables
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- Import data (change the path to where your CSV files are saved)
-- COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
-- FROM '<path>/Books.csv' CSV HEADER;

-- COPY Customers(Customer_ID, Name, Email, Phone, City, Country)
-- FROM '<path>/Customers.csv' DELIMITER ',' CSV HEADER;

-- COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
-- FROM '<path>/Orders.csv' CSV HEADER;


-- 2) Find the average price of books in the "Fantasy" genre:
select avg(price) as Average_price
from books where Genre = 'Fantasy';

-- 3) List customers who have placed at least 2 orders:
select customer_id, count(order_id) as Order_count
from orders
group by customer_id
having count(order_id) >=2;

-- 4) Find the most frequently ordered book:
-- (first version used LIMIT 1, but several books are tied, so WITH TIES shows all of them)
select o.book_id, b.Title, count(o.order_id) as order_count
from orders o
join books b on o.book_id=b.book_id
group by o.book_id, b.Title
order by order_count desc
fetch first 1 rows with ties;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
select * from books
where genre = 'Fantasy'
order by price DESC Limit 3;

-- 6) Retrieve the total quantity of books sold by each author:
select b.author, sum(o.quantity) as total_Books_sold
from orders o
join books b on o.book_id = b.book_id
Group by b.Author;

-- 7) List the cities where customers who spent over $30 are located:
-- (fixed: the amount is 30, and only the city is selected so DISTINCT gives one row per city)
select distinct c.city
from orders o
join customers c on c.customer_id = o.customer_id
where o.total_amount > 30;

-- 8) Find the customer who spent the most on orders:
select c.customer_id, c.name, sum(o.total_amount) as Total_spend
from orders o
join customers c on o.customer_id = c.customer_id
group by c.customer_id, c.name
order by Total_spend Desc limit 1;

-- 9) Calculate the stock remaining after fulfilling all orders:
select b.book_id, b.title, b.stock, coalesce(sum(o.quantity),0) as order_quantity,
b.stock - coalesce(sum(o.quantity),0) as Remaining_Quantity
from books b
left join orders o on b.book_id = o.book_id
group by b.book_id
order by remaining_quantity Asc;
