---
book: "6e §4.2.1–4.2.2"
chapter: 4
tags: [sql/view]
aliases: [view, create view, virtual relation, view expansion, views defined using other views]
status: new
last_revised:
---
# Views

> [!tldr]
> ```sql
> create view v [(col1, col2, …)] as <query>;
> ```
> A **view** is a **virtual relation**: SQL stores the **query**, not its result, and runs it whenever the view is used. So a view is **always up to date**.
> Uses: **hide** data (e.g. salaries), **simplify** complex queries, give each user a tailored view of the database ([[Data Abstraction and Data Independence|view level]]).

## Book example: hide salaries
A clerk needs instructor names and departments, but must not see salaries:

```sql
begin;
create view faculty as
    select ID, name, dept_name
    from instructor;
select name from faculty where dept_name = 'Biology';
rollback;
```

**Result** · 1 row

| name |
|---|
| Crick |

## Naming the columns
Needed when the query computes values (like `sum(salary)`):

```sql
begin;
create view departments_total_salary (dept_name, total_salary) as
    select dept_name, sum(salary)
    from instructor
    group by dept_name;
select * from departments_total_salary order by total_salary desc;
rollback;
```

**Result** · 7 rows

| dept_name | total_salary |
|---|---|
| Comp. Sci. | 232000.00 |
| Physics | 182000.00 |
| Finance | 170000.00 |
| History | 122000.00 |
| Elec. Eng. | 80000.00 |
| Biology | 72000.00 |
| Music | 40000.00 |

## Views always show current data
```sql
begin;
create view faculty as
    select ID, name, dept_name from instructor;
insert into instructor values ('99001', 'Turing', 'Comp. Sci.', 99000);
select * from faculty where dept_name = 'Comp. Sci.' order by ID;
rollback;
```

**Result** · 4 rows

| id | name | dept_name |
|---|---|---|
| 10101 | Srinivasan | Comp. Sci. |
| 45565 | Katz | Comp. Sci. |
| 83821 | Brandt | Comp. Sci. |
| 99001 | Turing | Comp. Sci. |

Turing was inserted **after** the view was created, and still appears: the view re-runs its query every time.

## Views defined using other views
Book example: `physics_fall_2009`, then a view on top of it:

```sql
begin;
create view physics_fall_2009 as
    select course.course_id, sec_id, building, room_number
    from course, section
    where course.course_id = section.course_id
      and course.dept_name = 'Physics'
      and section.semester = 'Fall'
      and section.year = 2009;
create view physics_fall_2009_watson as
    select course_id, room_number
    from physics_fall_2009
    where building = 'Watson';
select * from physics_fall_2009_watson;
rollback;
```

**Result** · 1 row

| course_id | room_number |
|---|---|
| PHY-101 | 100 |

- **depends directly on**: `physics_fall_2009_watson` uses `physics_fall_2009`.
- **depends on**: directly, or through a chain of views.
- **recursive**: a view that depends on itself (Ch 5).

**View expansion:** to run a query that uses a view, the DBMS replaces the view name with its definition, repeating until no views are left (this always terminates for non-recursive views).

## Quiz
> [!question]- Does a view store data?
> No (unless it's a *materialized* view). It stores the query, which is re-run on each use.

> [!question]- What is view expansion?
> Replacing each view name in a query by its defining query, repeated until no view names remain.

> [!question]- You insert a new instructor. Does `faculty` show them without any action?
> Yes. The view is computed from the base table at query time.

## Related
- [[Materialized Views]] · [[Updatable Views]] · [[Authorization on Views]] · [[WITH Clause]]
