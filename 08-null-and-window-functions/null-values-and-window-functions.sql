-- NULL handling (COALESCE) and window functions (ROW_NUMBER, DENSE_RANK, running SUM)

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

ALTER TABLE PRODUCTS ADD Column discount_price Numeric(10,2);

update products set discount_price = null
where product_name in ('Laptop', 'Smartphone');

update products set discount_price = Price * 0.9
where product_name not in ('Laptop', 'Smartphone');

select product_name,
	COALESCE (discount_price, price) as Final_price
from products;

-- Assign Unique row number to wact product with in the same category.

select product_name, category, price,
	row_number() over(Partition by category order by price Desc) as Ranking
from products;

select product_name, category, price,
	dense_rank() over(Partition by category order by price Desc) as Ranking1
from products;

select product_name, category, price,
	sum(price) over(Partition by category order by price ASC) as TOTAL_SUM
from products;