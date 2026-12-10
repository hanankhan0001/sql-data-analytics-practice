# 06 - Set operators

Two tables of fake students, `student_2023` and `student_2024`.

| Operator | What it does |
|---|---|
| `UNION` | combines both results and removes duplicates |
| `UNION ALL` | combines both results and keeps duplicates |
| `INTERSECT` | only rows that appear in both |
| `EXCEPT` | rows in the first result that are not in the second |

## Result: INTERSECT
Students A and B are the only ones in both years.

![Intersect](images/intersect-result-mine.png)

## What I learned
- Both queries must have the same number of columns, in the same order.
- `UNION` versus `UNION ALL` is about duplicates.
