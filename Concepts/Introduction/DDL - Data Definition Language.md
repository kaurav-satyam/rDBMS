---
book: "6e §1.4.2, §1.5.3"
chapter: 1
tags: [concept/intro]
aliases: [DDL, data definition language, consistency constraints]
status: new
last_revised:
---
# DDL: Data-Definition Language

> [!tldr]
> The **DDL** specifies the **database schema**, plus extra properties of the data such as **consistency constraints**.
> (A special kind of DDL, the *data storage and definition language*, specifies storage structures and access methods.)
> **The output of DDL statements goes into the [[Data Dictionary]].**

## Example (§1.5.3)
```sql
create table department (
    dept_name  char(20),
    building   char(15),
    budget     numeric(12,2)
);
```
Running this creates the table **and** records its description (name, columns, types) as metadata in the data dictionary.

## Consistency constraints the DDL can express
| Constraint | Meaning | SQL in this vault |
|---|---|---|
| **Domain constraints** | Each attribute has a domain of allowed values (its type). The most basic constraint; checked on every insert or update | [[SQL Basic Types]], [[User-Defined Types and Domains]] |
| **Referential integrity** | A value in one relation must appear in another (e.g. `course.dept_name` must exist in `department`) | [[Foreign Keys and Referential Integrity]], [[FOREIGN KEY Constraint]] |
| **Assertions** | Any condition the database must always satisfy. Domain and referential constraints are special cases | [[Assertions]] |
| **Authorization** | Who may do what: **read, insert, update, delete** authorization | [[Authorization]] |

> [!info] Book vs PostgreSQL
> PostgreSQL supports domains, foreign keys and authorization, but **not** `CREATE ASSERTION`. It refuses with *"CREATE ASSERTION is not yet implemented"* (see [[Assertions]]).

## Quiz
> [!question]- Where does the output of the DDL go?
> Into the **data dictionary**, which holds metadata (data about data).

> [!question]- Name the four kinds of constraints/information the DDL can specify (§1.4.2).
> Domain constraints, referential integrity, assertions, authorization.

> [!question]- What are the four kinds of authorization in §1.4.2?
> Read, insert, update, delete.

## Related
- [[Data Dictionary]] · [[DML - Data Manipulation Language]] · [[CREATE TABLE]] · [[Integrity Constraints]]
