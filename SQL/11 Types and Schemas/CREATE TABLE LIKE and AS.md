---
book: "6e §4.5.6"
chapter: 4
tags: [sql/ddl, pg-differs]
aliases: [create table like, create table as, CTAS, with data, copy table structure]
status: new
last_revised:
---
# CREATE TABLE … LIKE and … AS

> [!tldr]
> - `create table t (like r)`: a new **empty** table with the **same schema** as `r`.
> - `create table t as (query) with data`: a new table **filled with the query's result**, with columns taken from the query.

## LIKE: copy the structure
```sql
begin;
create temp table temp_instructor (like instructor including all);
select column_name, data_type, is_nullable
from information_schema.columns
where table_name = 'temp_instructor'
order by ordinal_position;
rollback;
```

**Result** · 4 rows

| column_name | data_type | is_nullable |
|---|---|---|
| id | character varying | NO |
| name | character varying | NO |
| dept_name | character varying | YES |
| salary | numeric | YES |

> [!info] Book vs PostgreSQL
> The book writes `create table temp_instructor like instructor;`. PostgreSQL needs **parentheses**: `create table temp_instructor (like instructor);`. By default only the columns and `not null` are copied; add `including all` to copy defaults, checks, indexes, etc. (Foreign keys are never copied.)

## AS: copy the data
Book example:

```sql
begin;
create table t1 as
    (select * from instructor where dept_name = 'Music')
with data;
select * from t1;
rollback;
```

**Result** · 1 row

| id | name | dept_name | salary |
|---|---|---|---|
| 15151 | Mozart | Music | 40000.00 |

- `with data` (the default in PostgreSQL) fills the table; `with no data` copies only the structure.
- Unlike a [[Views|view]], `t1` is a **snapshot**: later changes to `instructor` don't affect it.

## Quiz
> [!question]- What's the difference between `create table t1 as (select …)` and `create view v as select …`?
> `t1` stores a copy of the data at creation time; the view stores the query and always shows current data.

> [!question]- Does `create table t (like r)` copy the rows of `r`?
> No, only the structure.

## Related
- [[CREATE TABLE]] · [[Views]] · [[Materialized Views]]
