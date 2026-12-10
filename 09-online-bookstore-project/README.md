# 09 - Online Bookstore project

Three linked tables: **Books**, **Customers** and **Orders** (500 rows each, sample data from the course; CSV files not included).
`Orders` points to the other two with foreign keys.

## Questions I answered
Average price of a genre, customers with at least 2 orders, the most ordered book, top 3 most expensive books, total quantity sold per author, cities of customers who spent over $30, the top spending customer, and stock remaining after all orders.

## Results

**Q4 - most ordered book.** With `LIMIT 1` I got one book (ID 88, 4 orders):
![Limit 1](images/q04-most-ordered-book-mine.png)

But when I changed it to `LIMIT 5`, all five rows had 4 orders:
![Top 5](images/q04-ties-top5-mine.png)

With `FETCH FIRST 1 ROWS WITH TIES` it shows every book tied at the top, and there are **7**:
![Ties](images/q04-fixed-with-ties-mine.png)

**Q7 - cities where a customer had an order over $30.** One row per city, 283 cities:
![Cities](images/q07-cities-over-30-mine.png)

**Q8 - top spending customer** (about $1,399):
![Top customer](images/q08-top-customer-mine.png)

**Q9 - stock remaining.** Several books show negative stock, for example 2 in stock and 20 ordered:
![Stock](images/q09-remaining-stock-mine.png)

## Things I found
- Ties can hide behind `LIMIT 1`.
- Negative remaining stock means orders exceed stock. In real data I would check whether stock numbers are out of date or over-selling was allowed.
- Q7 is a little ambiguous. I read "spent over $30" as any single order over $30, not a customer's total spending.

## Fixes I made to my first version
- Q4 had a stray `=` that stopped it from running.
- Q7 used 300 instead of 30 and selected the amount next to `DISTINCT`, which returned one row per order (443) instead of one row per city (283).

## What I learned
- Joining three tables and using `GROUP BY` with `HAVING`.
- `LEFT JOIN` keeps books that nobody ordered.
- Checking a result for surprises is as important as writing the query.
