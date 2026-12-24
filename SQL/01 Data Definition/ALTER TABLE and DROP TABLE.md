---
book: "6e §3.2.2"
chapter: 3
tags: [sql/ddl]
aliases: [alter table, drop table, add column, drop column]
status: new
last_revised:
---
# ALTER TABLE and DROP TABLE

> [!tldr]
> ```sql
> alter table r add A D;        -- add attribute A with domain D (existing rows get NULL)
> alter table r drop A;         -- remove attribute A
> drop table r;                 -- remove the table AND its schema
> delete from r;                -- remove all ROWS, keep the (empty) table
> ```

## Add and drop a column
```sql
begin;
alter table department add column phone varchar(12);
select * from department where dept_name = 'Music';
alter table department drop column phone;
select * from department where dept_name = 'Music';
rollback;
```

**Result** · 1 row

| dept_name | building | budget | phone |
|---|---|---|---|
| Music | Packard | 80000.00 | null |

**Result** · 1 row

| dept_name | building | budget |
|---|---|---|
| Music | Packard | 80000.00 |

After `add`, every existing row has **NULL** in the new column. The book notes that many systems don't support dropping attributes; PostgreSQL does (`alter table r drop column A`; the word `column` is optional).

## `DROP TABLE` vs `DELETE FROM`
```sql
begin;
create table scratch (x int);
insert into scratch values (1), (2), (3);
delete from scratch;                       -- rows gone, table stays
select count(*) as rows_after_delete from scratch;
drop table scratch;                        -- table itself gone
select count(*) from scratch;
rollback;
```

**Result** · 1 row

| rows_after_delete |
|---|
| 0 |

> [!failure] PostgreSQL error
> ```text
> ERROR: relation "scratch" does not exist
> ```

After `delete` the table still exists, with 0 rows. After `drop` the table is gone, so querying it is an error. The comparison with `TRUNCATE` is in [[DROP TABLE vs DELETE FROM vs TRUNCATE]].

> [!info] PostgreSQL extras
> - `alter table r add constraint name check (…)` / `drop constraint name` ([[CHECK Constraint]])
> - `alter table r rename column a to b`, `alter table r alter column a type varchar(50)`
> - `drop table if exists r cascade` also drops objects that depend on `r` (views, FKs). The lab's schema script uses this.

## Quiz
> [!question]- After `alter table instructor add phone varchar(12)`, what value does `phone` have in existing rows?
> **NULL**.

> [!question]- What's the difference between `drop table r` and `delete from r`?
> `drop` removes the table and its schema. `delete` removes the rows but keeps the empty table.

## Related
- [[CREATE TABLE]] · [[DELETE]] · [[DROP TABLE vs DELETE FROM vs TRUNCATE]]
