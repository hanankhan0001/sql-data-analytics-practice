# SQL Data Analytics Practice

My SQL practice while I train to become a data analyst. Everything here is written in **PostgreSQL 18** and run in **pgAdmin 4**.
Each folder has the SQL file, a short README that explains the idea in my own words, and screenshots of the results from my own pgAdmin.

> **Where I am:** I am a beginner-to-intermediate SQL learner. This repo shows what I have practiced so far. It is not a production project.

## What is in this repo

| Folder | Topic | What I practiced |
|---|---|---|
| [01-create-and-alter-tables](01-create-and-alter-tables) | Tables | `CREATE TABLE`, `INSERT`, `DELETE`, `ALTER TABLE`, primary keys, `NOT NULL`, defaults |
| [02-fix-text-dates](02-fix-text-dates) | Data cleaning | Turning text dates in two styles into a real `DATE` column with `CASE` and `to_date()` |
| [03-joins](03-joins) | Joins | `INNER`, `LEFT`, `RIGHT` and `FULL JOIN` on two small tables |
| [04-employees-practice](04-employees-practice) | Practice | Assignment questions, `GROUP BY`, `AVG`, date filter, `UPDATE`, `RANK()` |
| [05-operators](05-operators) | Operators | Arithmetic, comparison, logical, `BETWEEN`, `LIKE`, `IN`, `IS NULL`, `ORDER BY`, `LIMIT` |
| [06-set-operators](06-set-operators) | Set operators | `UNION`, `UNION ALL`, `INTERSECT`, `EXCEPT` |
| [07-case-and-date-functions](07-case-and-date-functions) | Functions | String functions, date functions, `CASE` |
| [08-null-and-window-functions](08-null-and-window-functions) | NULLs and windows | `COALESCE`, `ROW_NUMBER`, `DENSE_RANK`, running `SUM` |
| [09-online-bookstore-project](09-online-bookstore-project) | Mini project | Three linked tables, joins, `GROUP BY` / `HAVING`, `LEFT JOIN`, insights |
| [10-hospital-assignment](10-hospital-assignment) | Assignment | 10 business questions on hospital data |

## Highlights

- **Ties hidden by `LIMIT 1`:** in the bookstore, "most ordered book" looked like one book, but 7 books were tied at 4 orders. I switched to `FETCH FIRST 1 ROWS WITH TIES`.
- **Negative stock:** the stock calculation shows books where more copies were ordered than were in stock (for example 2 in stock, 20 ordered). In a real job I would flag that as a data-quality issue.
- **A query that runs but is wrong:** in the date fix, a wrong format string did not give an error, it silently gave `0001-01-01 BC`. Lesson: always check the result.

## About the data

The practice data (CSV files and some table contents) comes from the courses I followed and is **not included** here. Names and emails in the scripts are fake sample data.
Each folder says what you need if you want to re-run it.

## Credits and honesty notes

- Course followed: [Master SQL in One Video | Full SQL Course in Hindi (Beginner to Advanced 2026)](https://www.youtube.com/watch?v=a4xjpxzqN1Q). The Hospital assignment is from the 30 Days SQL Micro Course. The practice data comes from the course channel.
- I wrote the queries myself while following the lessons. I used an AI assistant (Claude) to help organize this repo, write the README files and explain concepts, and to guide me step by step while I finished a few scripts (folders 01 to 03). The screenshots are from my own pgAdmin.

## Tools

PostgreSQL 18, pgAdmin 4, Git and GitHub.
