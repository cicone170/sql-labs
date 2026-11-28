# 🗄️ SQL Labs (MySQL)

Database lab exercises from my university course.
I came back to them, ran them on a real MySQL 8 server, and fixed what broke.

## 📁 What's inside

| Folder | Files | Topics |
|---|---|---|
| `01_gestion_projet/` | `gestion_projet.sql`, `backup_and_users.sql` | Create tables, insert, select, update, alter table, views, copy a database, users |
| `02_company/` | `company.sql` | Employees and departments: where, order by, aggregates, group by, having, joins |
| `03_cinema/` | `cinema.sql`, `privileges.sql` | Foreign keys, joins, subqueries, update and delete, grant and revoke |
| `04_students/` | `students.sql` | Alter table, check constraint, update with join, joins, privileges |

The numbers in the comments (`/*5*/`) are the numbers of the lab questions.
Some numbers are missing because those questions are not in this repo.

## ▶️ How to run

You need MySQL 8.0.16 or later.

```
mysql -u root -p < 01_gestion_projet/gestion_projet.sql
```

Run order:
1. `gestion_projet.sql`, then `backup_and_users.sql` (it needs the first database)
2. `company.sql`
3. `cinema.sql`, then `privileges.sql` (it needs the cinema tables)
4. `students.sql`

Every script starts by dropping and creating its own database, so you can run it again.
All passwords are placeholders for a local test server.

## 🔧 What I found and fixed

The first versions had been run one statement at a time. Run as a whole file on MySQL 8, they failed in many places.

**Tables and keys**
- In `students.sql`, a table pointed to another table that did not exist yet. The tables are now created in the right order.
- Table names had a different case in different places (`HISTORIQUE` and `historique`). Windows does not care, but Linux and macOS do. All names are lowercase now.
- A table had a column called `num_dep` that really held employee numbers. It is now `num_emp`.
- Added primary keys and foreign keys that were missing.
- `DateFin` was `varchar`. It is a `date` now. Salaries are `decimal`, not `float`.

**Queries**
- Two queries put a column in the `select` that was not in the `group by`. MySQL 8 refuses this.
- Two queries joined two tables without a join condition. One returned every student, the other every employee with every site.
- In `company.sql`, no department number matched any employee, so every join returned nothing. The numbers match now. I also added a few extra rows, so more queries return something.

**Deletes and views**
- Deleting a film or a room failed because other rows still pointed to it. The child rows are deleted first.
- Inserting into a view failed because the view did not contain the primary key. The file now shows both the failure and the fix.

**Privileges**
- The syntax is `database.table`. My first version wrote `table.*`, so the right went to a database that does not exist.
- `revoke all on *.*` removes only global rights, not table rights. The table rights are revoked one by one.
- MySQL does not allow a grant to `''@''` (everybody). A role does the same job.
- `GRANT ALL ON *.*` to a user on another machine is now limited to one database.

## ⚠️ Good to know

- The data is small and made up. The point is the SQL, not the numbers.
- These are course labs, so the queries are basic. For a bigger analysis, see my other repos.

---

<p align="center">Made by <a href="https://github.com/cicone170">Yacine</a> 🗄️</p>
