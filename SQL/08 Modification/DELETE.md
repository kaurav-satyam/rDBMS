---
book: "6e §3.9.1"
chapter: 3
tags: [sql/dml]
aliases: [delete, delete from, deletion, returning]
status: new
last_revised:
---
# DELETE

> [!tldr]
> ```sql
> delete from r
> where P;          -- no WHERE = delete ALL rows (the table stays)
> ```
> Deletes **whole tuples** from **one** relation. `where` can contain subqueries, even on the same relation. The DBMS **evaluates the condition for all rows first, then deletes**.

## Delete by condition
```sql
begin;
delete from instructor
where dept_name = 'Finance'
returning ID, name;          -- PostgreSQL extra: show the deleted rows
rollback;
```

**Result** · 2 rows

| id | name |
|---|---|
| 12121 | Wu |
| 76543 | Singh |

`returning` is a PostgreSQL extra: it shows what was deleted. The `begin … rollback` wrapper is there so you can try it safely.

## Delete everything
```sql
begin;
delete from prereq;
select count(*) as prereq_rows_left from prereq;
rollback;
```

**Result** · 1 row

| prereq_rows_left |
|---|
| 0 |

`delete from prereq;` empties the table but keeps it. Compare [[DROP TABLE vs DELETE FROM vs TRUNCATE]].

## Subquery on the same table: book example
*Delete instructors whose salary is below the average:*

```sql
begin;
delete from instructor
where salary < (select avg(salary) from instructor)
returning name, salary;
rollback;
```

**Result** · 5 rows

| name | salary |
|---|---|
| Srinivasan | 65000.00 |
| Mozart | 40000.00 |
| El Said | 60000.00 |
| Califieri | 62000.00 |
| Crick | 72000.00 |

> [!important] Test first, then delete
> The average (74,833.33) is computed **once, before** any row is deleted. If SQL deleted row by row and recomputed the average each time, the average would rise after each deletion and more rows would go. SQL avoids that by testing every row first and deleting afterwards.

## Deletes and foreign keys
Deleting a referenced row triggers the foreign key's action: **error** (default), **cascade**, or **set null**. In the lab:

- deleting an instructor **cascades** to their `teaches` rows;
- it **sets `advisor.i_ID` to NULL**.

See [[FOREIGN KEY Constraint]].

## Quiz
> [!question]- What does `delete from instructor;` do?
> Deletes **all** instructor rows; the empty table remains.

> [!question]- In `delete … where salary < (select avg(salary) from instructor)`, is the average recomputed as rows are deleted?
> No. All rows are tested against the original average first, then the qualifying rows are deleted.

> [!question]- Can one `delete` statement remove rows from two tables?
> Not directly: `delete` works on one relation. Other rows can disappear through `on delete cascade`.

## Related
- [[INSERT]] · [[UPDATE]] · [[FOREIGN KEY Constraint]] · [[Transactions]]
