# 04 - Employees practice

## Files
- `answers-to-assignment-questions.sql` - four assignment questions: select columns, `UPDATE` salaries by 10%, `DELETE` by age, add a column with `ALTER TABLE`.
- `employees-practice-queries.sql` - five practice queries on the course's sample employee data.

> Both files start with `DROP TABLE IF EXISTS employees`. Run them in a practice database, because they replace any table with that name.

## Results of the practice queries
**Average salary by department** (IT has two people, average 68,750)
![Average salary](images/avg-salary-by-department-mine.png)

**Joined in 2023 or later**
![Joined 2023](images/joined-2023-or-later-mine.png)

**Salary rank inside each department** with `RANK() OVER (PARTITION BY ...)`
![Rank](images/rank-salary-in-department-mine.png)

## Note on the data
The sample data comes from the course. The comments such as "IT should be 68750" are the results I expected, and the screenshots confirm them.

## What I learned
- `GROUP BY` with `AVG` and `COUNT`.
- Building text with `||` inside an `UPDATE`.
- A window function ranks rows inside each group without collapsing them like `GROUP BY` does.
- `ADD COLUMN IF NOT EXISTS` so a script can be run twice.
