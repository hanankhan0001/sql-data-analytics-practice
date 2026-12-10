# 05 - Operators

`operators.sql` covers:
- arithmetic (`salary * 12`, a 5% increase)
- comparison (`=`, `!=`, `>`, `>=`, `<=`)
- logical (`AND`, `OR`, `NOT`)
- `BETWEEN`, `LIKE '%@gmail.com'`, `IN (...)`, `IS NULL`
- `ORDER BY`, `LIMIT` for a top-5, and `COUNT(DISTINCT ...)`

## Result: yearly salary and a 5% raise
![Salary calculations](images/salary-calculations-mine.png)

## Data
It uses an `employee3` table with 1000 rows loaded from the course's `employee_data.csv` (not included in this repo).

## What I learned
- You can calculate new columns inside a `SELECT`.
- `LIKE` with `%` finds patterns in text.
- `IS NULL` is the only correct way to find empty values (`= NULL` does not work).
