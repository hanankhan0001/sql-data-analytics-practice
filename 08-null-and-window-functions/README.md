# 08 - NULLs and window functions

`null-values-and-window-functions.sql` covers:
- `COALESCE` to replace a NULL with another value (a final price when there is no discount price)
- `ROW_NUMBER()` and `DENSE_RANK()` with `PARTITION BY`
- a running total with `SUM() OVER (... ORDER BY ...)`

## Result: rank products by price inside each category
![Row number](images/row-number-by-category-mine.png)

## What I learned
- `COALESCE(a, b)` gives `a` unless it is NULL, then `b`.
- `PARTITION BY` restarts the numbering for each group.
- `ROW_NUMBER` never repeats a number, while `DENSE_RANK` gives tied rows the same rank.
