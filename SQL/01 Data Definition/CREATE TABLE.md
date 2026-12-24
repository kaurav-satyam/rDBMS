---
book: "6e §3.2.2"
chapter: 3
tags: [sql/ddl]
aliases: [create table, basic schema definition, primary key clause, foreign key clause]
status: new
last_revised:
---
# CREATE TABLE

> [!tldr]
> ```sql
> create table r (
>     A1 D1, A2 D2, ..., An Dn,          -- attributes and their domains
>     <integrity-constraint-1>,          -- primary key / foreign key / not null / ...
>     ...
> );
> ```
> The three constraints introduced in Ch 3: **`primary key (…)`** (implies NOT NULL + unique), **`foreign key (…) references s`**, and **`not null`**.

## Book example: `instructor`
```sql
create table instructor (
    ID          varchar(5),
    name        varchar(20) not null,
    dept_name   varchar(20),
    salary      numeric(8,2),
    primary key (ID),
    foreign key (dept_name) references department
);
```
`references department` with no column list means "references department's **primary key**". The full University DDL is in `Lab/sql/01_schema.sql` ([[Setup]]).

## Try it safely
```sql
begin;
create table dept_demo (
    dept_name  varchar(20),
    building   varchar(15),
    budget     numeric(12,2),
    primary key (dept_name)
);
insert into dept_demo values ('Physics', 'Watson', 70000);
select * from dept_demo;
rollback;
```

**Result** · 1 row

| dept_name | building | budget |
|---|---|---|
| Physics | Watson | 70000.00 |

## The DBMS enforces the constraints
**NOT NULL**:
```sql
insert into instructor (ID, name, dept_name, salary)
values ('10211', null, 'Biology', 66000);
```

> [!failure] PostgreSQL error
> ```text
> ERROR: null value in column "name" of relation "instructor" violates not-null constraint
> DETAIL: Failing row contains (10211, null, Biology, 66000.00).
> ```

**PRIMARY KEY** (no duplicates):
```sql
insert into instructor values ('10101', 'Duplicate', 'Comp. Sci.', 50000);
```

> [!failure] PostgreSQL error
> ```text
> ERROR: duplicate key value violates unique constraint "instructor_pkey"
> DETAIL: Key (id)=(10101) already exists.
> ```

**FOREIGN KEY** (referenced value must exist):
```sql
insert into instructor values ('99999', 'Nobody', 'Astronomy', 50000);
```

> [!failure] PostgreSQL error
> ```text
> ERROR: insert or update on table "instructor" violates foreign key constraint "instructor_dept_name_fkey"
> DETAIL: Key (dept_name)=(Astronomy) is not present in table "department".
> ```

## Inserting and removing data (preview)
```sql
insert into instructor values ('10211', 'Smith', 'Biology', 66000);  -- values in column order
delete from student;                -- removes ALL rows, keeps the table
drop table student;                 -- removes the table itself
```
See [[INSERT]], [[DELETE]], [[ALTER TABLE and DROP TABLE]], [[DROP TABLE vs DELETE FROM vs TRUNCATE]].

> [!tip] Constraint placement
> A single-column constraint can go on the column (`ID varchar(5) primary key`) or as a separate clause (`primary key (ID)`). Multi-column keys **must** use the separate clause: `primary key (course_id, sec_id, semester, year)`.

## Quiz
> [!question]- Which two constraints does `primary key (ID)` imply?
> `ID` must be **non-null** and **unique**.

> [!question]- In `foreign key (dept_name) references department`, which column of `department` is referenced?
> Its **primary key** (`dept_name`), because no column list is given.

> [!question]- How do you declare a composite primary key?
> As a separate clause listing all the columns: `primary key (A1, A2, …)`.

## Related
- [[SQL Basic Types]] · [[Keys]] · [[Integrity Constraints]] · [[FOREIGN KEY Constraint]] · [[CREATE TABLE LIKE and AS]] · [[Default Values]]
