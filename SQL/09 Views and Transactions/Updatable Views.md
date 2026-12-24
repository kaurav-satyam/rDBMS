---
book: "6e §4.2.4"
chapter: 4
tags: [sql/view, pg-differs]
aliases: [updatable view, update of a view, with check option, insert into view]
status: new
last_revised:
---
# Updatable Views

> [!tldr]
> Inserting, updating or deleting **through a view** must be translated into changes to the **base table**, which is only possible for simple views.
> **A view is updatable (SQL standard) if:**
> 1. `from` has **only one** database relation;
> 2. `select` has **only attribute names**: no expressions, aggregates or `distinct`;
> 3. every attribute **not** in `select` can be NULL (no `not null` and not part of the primary key);
> 4. no `group by` or `having`.
>
> `with check option` rejects changes that would produce rows the view itself can't see.

## Insert through a simple view: missing columns become NULL
```sql
begin;
create view faculty as
    select ID, name, dept_name from instructor;
insert into faculty values ('30765', 'Green', 'Music');
select * from instructor where ID = '30765';
rollback;
```

**Result** · 1 row

| id | name | dept_name | salary |
|---|---|---|---|
| 30765 | Green | Music | null |

The `salary` column isn't in `faculty`, so Green gets **NULL**. And `check (salary > 29000)` doesn't stop it, because a NULL check is UNKNOWN, which passes ([[CHECK passes when the condition is UNKNOWN]]).

## A view with GROUP BY can't be updated
```sql
begin;
create view departments_total_salary (dept_name, total_salary) as
    select dept_name, sum(salary) from instructor group by dept_name;
insert into departments_total_salary values ('Astronomy', 0);
rollback;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: cannot insert into view "departments_total_salary"
> DETAIL: Views containing GROUP BY are not automatically updatable.
> HINT: To enable inserting into the view, provide an INSTEAD OF INSERT trigger or an unconditional ON INSERT DO INSTEAD rule.
> ```

What would "insert department Astronomy with total salary 0" mean for `instructor`? There's no sensible translation.

## Rows that "fall out" of the view
Book example: insert a **Biology** instructor through a **History** view:

```sql
begin;
create view history_instructors as
    select * from instructor where dept_name = 'History';
insert into history_instructors values ('25566', 'Brown', 'Biology', 100000);
select (select count(*) from history_instructors where ID = '25566') as visible_in_view,
       (select count(*) from instructor          where ID = '25566') as stored_in_instructor;
rollback;
```

**Result** · 1 row

| visible_in_view | stored_in_instructor |
|---|---|
| 0 | 1 |

The insert succeeded, but the new row is invisible through the view that created it.

## `with check option` prevents that
```sql
begin;
create view history_instructors as
    select * from instructor where dept_name = 'History'
    with check option;
insert into history_instructors values ('25566', 'Brown', 'Biology', 100000);
rollback;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: new row violates check option for view "history_instructors"
> DETAIL: Failing row contains (25566, Brown, Biology, 100000.00).
> ```

> [!info] Book vs PostgreSQL
> - PostgreSQL makes simple views **automatically updatable**, following roughly the standard's rules above.
> - For other views, use `INSTEAD OF` **triggers** (the hint in the error above). The book mentions these too; triggers are Ch 5.
> - The book's other example, a view **joining** `instructor` and `department`, isn't updatable automatically, because one view row comes from two tables.

## Quiz
> [!question]- Why is a view with `group by` not updatable?
> One view row is an aggregate of many base rows, so there's no unique way to turn a change to it into changes to the base table.

> [!question]- What does `with check option` do?
> Rejects inserts and updates through the view if the resulting row wouldn't satisfy the view's `where` condition.

> [!question]- Inserting through `faculty(ID, name, dept_name)`: what value does `salary` get?
> NULL (or the column's default, if it has one).

## Related
- [[Views]] · [[Materialized Views]] · [[CHECK Constraint]] · [[Authorization on Views]]
