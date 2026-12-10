# 03 - Joins

Two small tables: `employees3` (5 people) and `departments` (4 departments).
Two special cases are built in: **Simran has no department** (NULL) and **HR has no employees**.

| Join | Rows | Simran | HR | Keeps |
|---|---|---|---|---|
| INNER JOIN | 4 | no | no | only rows that match on both sides |
| LEFT JOIN | 5 | yes | no | everything from the left table |
| RIGHT JOIN | 5 | no | yes | everything from the right table |
| FULL JOIN | 6 | yes | yes | everything from both |

## Results
**INNER JOIN**
![Inner join](images/inner-join-result-mine.png)

**LEFT JOIN**
![Left join](images/left-join-result-mine.png)

**RIGHT JOIN**
![Right join](images/right-join-result-mine.png)

**FULL JOIN**
![Full join](images/full-join-result-mine.png)

## How this was made
I predicted the row count before running each join, then checked it against pgAdmin. The first join was explained to me by an AI assistant, and I wrote the other three myself by changing one keyword.

## What I learned
- A join matches rows using a shared column (`department_id`).
- Rows with no match show `NULL` in the other table's columns.
- LEFT JOIN is the one I expect to use most: "all customers, and their orders if they have any".
