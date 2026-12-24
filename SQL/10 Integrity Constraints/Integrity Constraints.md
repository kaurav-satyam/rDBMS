---
book: "6e §4.4, §4.4.1"
chapter: 4
tags: [sql/constraint, hub]
aliases: [integrity constraints, constraints, constraints on a single relation]
status: new
last_revised:
---
# Integrity Constraints (hub)

> [!tldr]
> **Integrity constraints** keep authorised changes from breaking the data's consistency. The DBMS checks them on every insert, update and delete, and **rejects** violations.
> Declared in `create table` or added later with `alter table r add constraint …`.

## The constraints in Ch 4
| Constraint | Guarantees | Where | Note |
|---|---|---|---|
| `not null` | no NULLs in the column | single relation | [[NOT NULL Constraint]] |
| `primary key (…)` | unique + not null | single relation | [[Keys]], [[CREATE TABLE]] |
| `unique (…)` | no two rows equal on these columns (NULLs allowed) | single relation | [[UNIQUE Constraint]] |
| `check (P)` | every row satisfies P (or P is UNKNOWN) | single relation | [[CHECK Constraint]] |
| `foreign key … references` | values exist in the referenced table | two relations | [[FOREIGN KEY Constraint]] |
| `create assertion` | any condition on the whole database | whole DB | [[Assertions]] (not in PostgreSQL) |

Related features: [[Deferred Constraint Checking]] (check at commit instead of per statement), [[User-Defined Types and Domains]] (constraints attached to a type).

## Examples from the University DDL (`Lab/sql/01_schema.sql`)
```sql
budget    numeric(12,2) check (budget > 0)
credits   numeric(2,0)  check (credits > 0)
salary    numeric(8,2)  check (salary > 29000)
semester  varchar(6)    check (semester in ('Fall', 'Winter', 'Spring', 'Summer'))
year      numeric(4,0)  check (year > 1701 and year < 2100)
name      varchar(20)   not null
foreign key (dept_name) references department on delete set null
foreign key (course_id) references course     on delete cascade
```

## Naming constraints
```sql
alter table course add constraint credits_range check (credits between 1 and 6);
alter table course drop constraint credits_range;
```
A name makes error messages readable and lets you drop the constraint later. Unnamed constraints get generated names like `instructor_salary_check`.

## Quiz
> [!question]- Which constraints involve only one relation?
> `not null`, `unique`, `primary key`, `check`.

> [!question]- What does a constraint violation do to the statement?
> The statement fails and has no effect. Inside a transaction block in PostgreSQL, the whole transaction becomes aborted.

## Related
- [[DDL - Data Definition Language]] · [[Data Dictionary]] · [[CREATE TABLE]]
