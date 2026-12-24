---
book: "6e §4.5.7"
chapter: 4
tags: [sql/ddl, pg-differs]
aliases: [schema, catalog, create schema, search_path, SQL environment, three-level naming]
status: new
last_revised:
---
# Schemas, Catalogs, and Environments

> [!tldr]
> SQL names relations in **three levels**: **catalog → schema → relation**. Full name: `catalog5.univ_schema.course`.
> Each user and connection has a **default catalog and schema**, so you normally write just `course`. The user, connection, catalog and schema together form the **SQL environment**.

## The book's hierarchy vs PostgreSQL
| Book | PostgreSQL | In your lab |
|---|---|---|
| catalog | **database** | `rdbms_lab` |
| schema | **schema** | `public` (default) |
| relation | table / view | `instructor` |

```sql
select current_database(), current_schema(), current_user;
-- in your lab: rdbms_lab | public | developer
```

## Creating a schema and finding tables in it
```sql
begin;
create schema sandbox;
create table sandbox.instructor (ID varchar(5), name varchar(20));
insert into sandbox.instructor values ('1', 'Copy');
set local search_path = sandbox, public;
select name from instructor;                       -- finds sandbox.instructor first
select count(*) as public_instructor_rows from public.instructor;
rollback;
```

**Result** · 1 row

| name |
|---|
| Copy |

**Result** · 1 row

| public_instructor_rows |
|---|
| 12 |

PostgreSQL finds an unqualified name by searching the schemas listed in **`search_path`**, in order. With `sandbox` first, `instructor` meant `sandbox.instructor`. Fully qualified `public.instructor` still reaches the real table.

> [!info] Book vs PostgreSQL
> - PostgreSQL can't query **across databases** (catalogs) in one statement. Schemas within one database are how you separate things.
> - `create schema s;` and `drop schema s [cascade];` follow the book. `set search_path = s, public;` is PostgreSQL's way to set the default schema.

## Why schemas?
- Different users or applications can each have their own `course` table without clashing.
- Grouping related tables; granting privileges per schema ([[Authorization on Schemas]]).

## Quiz
> [!question]- What are the three levels of SQL's naming hierarchy?
> Catalog → schema → relation.

> [!question]- In PostgreSQL, what corresponds to the SQL *catalog*?
> A **database**.

## Related
- [[Instances and Schemas]] · [[Data Dictionary]] · [[Authorization on Schemas]]
