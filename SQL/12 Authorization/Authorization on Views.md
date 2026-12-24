---
book: "6e §4.6.3"
chapter: 4
tags: [sql/authorization, sql/view]
aliases: [view authorization, views for security, row-level access via views]
status: new
last_revised:
---
# Authorization on Views

> [!tldr]
> Grant access to a **view** but **not** to the base table, and users see only the rows and columns you choose.
> Creating a view gives its creator **no extra privileges**: to create a view you need `select` on the underlying relations, and the privileges you get on the view are limited by the ones you have on them.

## Book idea: staff who may see only one department
(The book uses `geo_instructor`, for Geology; here it's Physics, which has data.)

```sql
begin;
create view physics_instructor as
    select ID, name, dept_name
    from instructor
    where dept_name = 'Physics';
create role staff;
grant select on physics_instructor to staff;
set role staff;
select * from physics_instructor;
select * from instructor;
rollback;
```

**Result** · 2 rows

| id | name | dept_name |
|---|---|---|
| 22222 | Einstein | Physics |
| 33456 | Gold | Physics |

> [!failure] PostgreSQL error
> ```text
> ERROR: permission denied for table instructor
> ```

`staff` can read the view, but `select * from instructor` is refused. The view is the security boundary.

## Rules (book §4.6.3)
- To **create** a view you need `select` on every relation it uses.
- A user who creates a view **can't** use it to get privileges they didn't have, e.g. `update` through the view if they lack `update` on the base table.
- The same idea applies to functions and procedures: by default they run with the **creator's** privileges (SQL:2003 also allows `sql security invoker`).

## Quiz
> [!question]- How can you let a clerk see instructors' names but not salaries?
> Create a view without `salary` and grant `select` on the view only, not on `instructor`.

> [!question]- Does creating a view give you `update` on it automatically?
> Only if you already have `update` on the base relation (and the view is updatable).

## Related
- [[Views]] · [[Updatable Views]] · [[GRANT and REVOKE]]
