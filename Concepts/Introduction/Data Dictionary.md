---
book: "6e §1.4.2 (p. 10)"
chapter: 1
tags: [concept/intro, pg-differs]
aliases: [data dictionary, system catalog, metadata, catalog]
status: new
last_revised:
---
# Data Dictionary

> [!tldr]
> The **data dictionary** is where the DBMS keeps **metadata**, i.e. *data about data*: schemas, constraints, and authorizations.
> The output of every [[DDL - Data Definition Language|DDL]] statement is stored here. The DBMS checks it before every operation, and only the DBMS itself reads or updates it directly.

## What it stores
1. **Domain constraints**: the type and allowed values of each attribute (`int`, `varchar(20)`, `numeric(8,2)`…).
2. **Referential integrity constraints**: e.g. `instructor.dept_name` must exist in `department`.
3. **Assertions**: conditions that must always hold.
4. **Authorization**: who may read, insert, update or delete what.

It stores **metadata, not application data**. It describes how the data is structured, related, constrained, and accessed.

## How it's used
Before running any statement, the DBMS consults the dictionary. For example, when you insert a new `instructor` row it checks:

- the values match the declared types (domain);
- the `dept_name` exists in `department` (referential integrity);
- `salary > 29000` (check constraint);
- you have the `insert` privilege (authorization).

## See it in PostgreSQL
PostgreSQL calls its data dictionary the **system catalog** (`pg_catalog.*`). The SQL-standard view over it is `information_schema`.

All tables in the lab database:

```sql
select table_name
from information_schema.tables
where table_schema = 'public'
order by table_name;
```

**Result** · 11 rows

| table_name |
|---|
| advisor |
| classroom |
| course |
| department |
| instructor |
| prereq |
| section |
| student |
| takes |
| teaches |
| time_slot |

The constraints stored for `instructor`, which are exactly the ones its `CREATE TABLE` declared:

```sql
select constraint_name, constraint_type
from information_schema.table_constraints
where table_name = 'instructor'
order by constraint_type, constraint_name;
```

**Result** · 5 rows

| constraint_name | constraint_type |
|---|---|
| instructor_id_not_null | CHECK |
| instructor_name_not_null | CHECK |
| instructor_salary_check | CHECK |
| instructor_dept_name_fkey | FOREIGN KEY |
| instructor_pkey | PRIMARY KEY |

> [!info] Book vs PostgreSQL
> - Recent PostgreSQL versions (18 in the lab) list `NOT NULL` columns as `CHECK` constraints named `<table>_<column>_not_null`, as shown above.
> - PostgreSQL has no `CREATE ASSERTION` ([[Assertions]]).
> - psql shortcuts read the catalog for you: `\dt` lists tables, `\d instructor` describes one ([[Setup]]).

## Quiz
> [!question]- Does the data dictionary contain the rows of `instructor`?
> No. It contains **metadata** about `instructor` (its columns, types, keys, constraints, privileges), not the rows themselves.

> [!question]- What is the data dictionary called in PostgreSQL, and how can you query it with standard SQL?
> The **system catalog** (`pg_catalog`). The standard way to query it is through the views in `information_schema`.

## Related
- [[DDL - Data Definition Language]] · [[Storage Manager]] (which stores the dictionary) · [[Schemas, Catalogs, and Environments]]
