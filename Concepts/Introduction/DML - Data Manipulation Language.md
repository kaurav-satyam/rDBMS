---
book: "6e §1.4.1, §1.5.2"
chapter: 1
tags: [concept/intro]
aliases: [DML, data manipulation language, query language, procedural DML, declarative DML]
status: new
last_revised:
---
# DML: Data-Manipulation Language

> [!tldr]
> The **DML** lets users **retrieve, insert, delete, and modify** data.
> - **Procedural DML**: you say *what* data you want **and how** to get it.
> - **Declarative (nonprocedural) DML**: you say only *what* you want, and the DBMS works out how. **SQL is declarative.**
>
> A **query** is a statement that retrieves data; the part of the DML used for queries is the **query language**.

## The four DML operations
| Operation | SQL | Vault note |
|---|---|---|
| Retrieve | `SELECT` | [[SELECT FROM WHERE]] |
| Insert | `INSERT` | [[INSERT]] |
| Delete | `DELETE` | [[DELETE]] |
| Modify | `UPDATE` | [[UPDATE]] |

## Book examples (§1.5.2), run on the lab
Find the names of all instructors in the History department:

```sql
select instructor.name
from instructor
where instructor.dept_name = 'History';
```

**Result** · 2 rows

| name |
|---|
| El Said |
| Califieri |

A query can use several tables. Here, find the IDs and department names of instructors in departments with a budget over 95,000:

```sql
select instructor.ID, department.dept_name
from instructor, department
where instructor.dept_name = department.dept_name
  and department.budget > 95000;
```

**Result** · 5 rows

| id | dept_name |
|---|---|
| 10101 | Comp. Sci. |
| 12121 | Finance |
| 45565 | Comp. Sci. |
| 76543 | Finance |
| 83821 | Comp. Sci. |

Notice what's missing: no loops, no file names, no indices. That's what *declarative* means. The [[Query Processor]] decides how to run it.

## Quiz
> [!question]- Is SQL procedural or declarative?
> **Declarative** (nonprocedural). Relational algebra, by contrast, is procedural ([[Relational Query Languages]]).

> [!question]- Why are declarative languages easier to learn but harder to implement?
> The user doesn't specify *how* to get the data, so the system has to find an efficient way itself (query optimisation).

## Related
- [[DDL - Data Definition Language]] · [[SQL Overview]] · [[Query Processor]] · [[Database Access from Application Programs]]
