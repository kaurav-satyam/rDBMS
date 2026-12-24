---
book: "6e §4.4.2"
chapter: 4
tags: [sql/constraint]
aliases: [not null, not null constraint]
status: new
last_revised:
---
# NOT NULL Constraint

> [!tldr]
> `A D not null` forbids NULL in attribute A. **Primary-key attributes are automatically NOT NULL** (SQL's rule).
> Use it wherever NULL makes no sense: `instructor.name`, `student.name`, `department.budget`…

## Syntax
```sql
name    varchar(20) not null,
budget  numeric(12,2) not null
```

## Violation
```sql
insert into instructor (ID, name, dept_name, salary)
values ('10211', null, 'Biology', 66000);
```

> [!failure] PostgreSQL error
> ```text
> ERROR: null value in column "name" of relation "instructor" violates not-null constraint
> DETAIL: Failing row contains (10211, null, Biology, 66000.00).
> ```

## Adding or removing it later (PostgreSQL)
```sql
alter table department alter column budget set not null;
alter table department alter column budget drop not null;
```
`set not null` fails if any existing row already has NULL there.

## Quiz
> [!question]- Do you need to write `not null` on a primary-key column?
> No. Primary-key attributes are implicitly NOT NULL.

> [!question]- Why does the book recommend avoiding NULLs in general?
> They complicate comparisons, aggregates and logic (UNKNOWN). See [[NULL Values]].

## Related
- [[Integrity Constraints]] · [[NULL Values]] · [[Keys]]
