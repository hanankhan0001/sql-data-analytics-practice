-- String functions, date functions and CASE (uses the products table)

DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price NUMERIC(10, 2),
    quantity INT,
    added_date DATE,
    discount_rate NUMERIC(5, 2)
);

INSERT INTO products (product_name, category, price, quantity, added_date, discount_rate) VALUES
('Laptop', 'Electronics', 75000.50, 10, '2024-01-15', 10.00),
('Smartphone', 'Electronics', 45000.99, 25, '2024-02-20', 5.00),
('Headphones', 'Accessories', 1500.75, 50, '2024-03-05', 15.00),
('Office Chair', 'Furniture', 5500.00, 20, '2023-12-01', 20.00),
('Desk', 'Furniture', 8000.00, 15, '2023-11-20', 12.00),
('Monitor', 'Electronics', 12000.00, 8, '2024-01-10', 8.00),
('Printer', 'Electronics', 9500.50, 5, '2024-02-01', 7.50),
('Mouse', 'Accessories', 750.00, 40, '2024-03-18', 10.00),
('Keyboard', 'Accessories', 1250.00, 35, '2024-03-18', 10.00),
('Tablet', 'Electronics', 30000.00, 12, '2024-02-28', 5.00);
update products set quantity = 2 where product_name = 'Monitor'; 
select * from products;

-- GET all the Category in Upper and Lower case

select upper(category) as category_in_capitol_Letters from products;
select lower(category) as category_in_Lower_Letters from products;

-- Join the product name and category with Hypen.
select concat(Product_name,' ', category) as Prodects_details from products;

-- substring Extract the first 5 character from products
Select substring(product_name, 1, 25) as Short_name from products;

-- Count lenth
Select product_name, length(product_name) as Count_of_Character from products;

-- revmove kleading and triming spaces from string
select trim('   Moniter   ') as Trim_text;


-- replace the words "phone" from Device in products name
select replace(product_name, 'phone', 'Device') as Update_name from products;

--------- DATE FUNCTION---------------------------------------------------------------

-- now() current date and time
Select now() As Current_DateTime;
-- curent Date 
Select current_Date as  Todays_Date;
select added_date,current_date,(current_date - added_date) as Days_difference from Products;


-- Extract function 
select product_name, 
 extract (Year from added_date) As Year_Added,
 extract (Month from added_date) As Month_Added,
 extract (Day from added_date) As Day_Added
 from Products;


 -- claculate age between dates 

select product_name,
	AGE(current_Date, added_date) as Age_Since_added
	from products;

-- To CHAR() as custom format (DD-MON-Year)

select product_name,
	To_char(added_date, 'DD-MM-YYYY') as Format_Date
	from products;

-- Date Part Gets the spacific Date
select product_name, added_date, Date_Part('day', added_date) as Day_of_weeks From products;

-- Date_Trunck 

select product_name, added_date,
	Date_TRUNC('Month',added_date) as Month_Start,
	Date_part('isodow',added_date) as Day_of_week
	from products;
-- interval _ add or subtract time intervals 
select product_name, added_date,
	added_date + interval '6 Months' as New_Days
	from products;
--Current_Time Get curent Time
Select current_time as Current_time;

-- To_Date()  Convert String into Date
Select To_Date('09-18-2026', 'MM-DD-YYYY') as DATE_INTIGERS;

Select * from Products;

-- Case Frunction

Select product_name, Price,
	Case
		when Price >= 50000 then 'Expensive'
		when price >= 10000 and price <= 49999 then 'Moderate'
		else 'Affordable'
		End As Price_category
		From Products;
-- Assignment from Lesson no 25
Select product_name, Quantity,
	Case
		when Quantity >= 10 then 'IN STOCK'
		when Quantity >= 5 or price <= 9 then 'LIMITED STOCK'
		else 'Out Of Stock Soon'
		End As Quantity_available
		From Products;
--- Case with like OPerator 
Select product_name, category,
	Case
		when category Like 'Electronics%' then 'Electronics Item' 
		when category Like 'Accessories%' then 'Accessories Item'
		else 'Furniture Item'
		End As Category_Items
		From Products;