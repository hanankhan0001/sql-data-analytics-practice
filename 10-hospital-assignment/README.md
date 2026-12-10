# 10 - Hospital data analysis

Ten business questions on a hospital table (hospital, city, department, doctors, patients, admission and discharge dates, medical expenses).
This is the assignment from the 30 Days SQL Micro Course. The data file is not included in this repo.

First I converted the two date columns from text to `DATE` with `ALTER TABLE ... ALTER COLUMN ... TYPE DATE USING to_date(...)`.

| # | Question | Screenshot |
|---|---|---|
| 1 | Total number of patients | [view](images/q01-total-patients-mine.png) |
| 2 | Average number of doctors per hospital | [view](images/q02-avg-doctors-mine.png) |
| 3 | Top 3 departments by patients | [view](images/q03-top-departments-mine.png) |
| 4 | Hospital with the highest medical expenses | [view](images/q04-max-expenses-mine.png) |
| 5 | Daily average medical expenses per hospital | [view](images/q05-daily-expenses-mine.png) |
| 6 | Longest hospital stay | [view](images/q06-longest-stay-mine.png) |
| 7 | Patients treated per city | [view](images/q07-patients-per-city-mine.png) |
| 8 | Average length of stay per department | [view](images/q08-avg-stay-per-dept-mine.png) |
| 9 | Department with the fewest patients | [view](images/q09-lowest-department-mine.png) |
| 10 | Monthly medical expenses | [view](images/q10-monthly-expenses-mine.png) |

## Two examples

**Q3 - top 3 departments** (Urology, Neurology, ENT)
![Q3](images/q03-top-departments-mine.png)

**Q10 - monthly expenses** (13 months)
![Q10](images/q10-monthly-expenses-mine.png)

## What I would improve
- `DATE_TRUNC` returns a timestamp with time zone, so the month shows as `2023-01-01 00:00:00-06`. Casting it with `::date` would give a clean date.
- Q6 uses `LIMIT 1`, so if two stays had the same length only one would show.

## What I learned
- Converting text columns to dates before calculating with them.
- Subtracting two dates to get days, and averaging that per group.
- `GROUP BY` with `SUM`, `AVG`, `ORDER BY` and `LIMIT` to answer ranking questions.
