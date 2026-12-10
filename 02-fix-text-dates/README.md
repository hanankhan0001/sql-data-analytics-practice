# 02 - Fix text dates

## The problem
Dates were stored as **text** in two styles: `23-05-2024` (dashes) and `2/10/2021` (slashes). Text dates cannot be sorted or calculated properly.

## What the script does
1. Adds a real `DATE` column next to the text column.
2. Uses a `CASE` to check which style each row has (`LIKE '%-%'` or `LIKE '%/%'`).
3. Converts each one with `to_date(text, format)`, using `DD-MM-YYYY` or `DD/MM/YYYY`.

## Result
![Dates fixed](images/date-fix-result-mine.png)

Both styles now end up as proper dates. For example `2/10/2021` becomes `2021-10-02`.

## A mistake worth remembering
My first run used a placeholder format string. PostgreSQL did not give an error, it filled the slash rows with `0001-01-01 BC`. A query can run successfully and still be wrong, so I check results every time.

## How this was made
The idea comes from cleaning the course's employee data, where the joining dates were mixed. I finished the `CASE` with step-by-step help from an AI assistant and tested it on a small practice table so my real table stayed safe.

## What I learned
- `to_date()` needs a format that matches the text exactly.
- One branch per date style in a `CASE`.
- Always check the result, not just that the query ran.
