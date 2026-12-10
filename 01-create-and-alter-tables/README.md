# 01 - Create and alter tables

## What is in this folder
- `how-to-create-a-table.sql` - a `users` table with a primary key, a `NOT NULL` rule and a column that fills itself with the current time.
- `create-table-and-insert-values.sql` - a table with `SERIAL` (auto-numbering) and several rows inserted at once.
- `delete-and-alter-table.sql` - `DELETE` some rows and `ALTER TABLE ... DROP` a column.

## Key ideas
- A table is like a register: first you choose the columns, then you add rows.
- `primary key` means no two rows can share the same value in that column.
- `default current_timestamp` fills a column automatically when a row is inserted.
- `DELETE` removes rows, `ALTER TABLE` changes the table itself.

## How this was made
I wrote the table definitions while following the course. The first script was unfinished in my notes, so I completed it step by step with help from an AI assistant. All names and emails are fake sample data.

## What I learned
- How to read and write a `CREATE TABLE` statement, and why commas and the closing `);` matter.
- The difference between deleting rows and changing a table's structure.
