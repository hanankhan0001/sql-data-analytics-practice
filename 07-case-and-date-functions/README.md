# 07 - String functions, date functions and CASE

`string-date-and-case-functions.sql` uses a small `products` table and covers:
- strings: `UPPER`, `LOWER`, `CONCAT`, `SUBSTRING`, `LENGTH`, `TRIM`, `REPLACE`
- dates: `NOW()`, `CURRENT_DATE`, `EXTRACT`, `AGE`, `TO_CHAR`, `DATE_TRUNC`, intervals, `TO_DATE`
- `CASE` for labels, including a `CASE` with `LIKE`

## Result: price categories with CASE
![Case](images/case-price-category-mine.png)

## What I learned
- `CASE` works like if / else inside a query.
- `EXTRACT` pulls the year, month or day out of a date.
- Subtracting dates gives a number of days.
