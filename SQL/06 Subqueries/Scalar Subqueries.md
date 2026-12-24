---
book: "6e §3.8.7"
chapter: 3
tags: [sql/subquery]
aliases: [scalar subquery, single value subquery, subquery in select]
status: new
last_revised:
---
# Scalar Subqueries

> [!tldr]
> A **scalar subquery** returns **one row with one column**, so it can be used wherever a **value** is allowed: in `select`, `where`, `having`, or in `update … set`.
> - More than one row → **runtime error**.
> - Zero rows → **NULL**.

## Book example: number of instructors per department
```sql
select dept_name,
       (select count(*)
        from instructor
        where department.dept_name = instructor.dept_name) as num_instructors
from department;
```

**Result** · 7 rows

| dept_name | num_instructors |
|---|---|
| Biology | 1 |
| Comp. Sci. | 3 |
| Elec. Eng. | 1 |
| Finance | 2 |
| History | 2 |
| Music | 1 |
| Physics | 2 |

Correlated: for each `department` row, count the matching instructors. (Unlike `group by` on `instructor`, this also shows departments with **0** instructors.)

## Too many rows is an error
```sql
select name,
       (select course_id from teaches where teaches.ID = instructor.ID) as course
from instructor;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: more than one row returned by a subquery used as an expression
> ```

Srinivasan teaches three courses, so which `course` value should go in his row? Narrow the subquery down or aggregate it.

## Zero rows gives NULL
```sql
select name,
       (select course_id
        from teaches
        where teaches.ID = instructor.ID and semester = 'Fall') as fall_course
from instructor
where dept_name = 'Physics';
```

**Result** · 2 rows

| name | fall_course |
|---|---|
| Einstein | PHY-101 |
| Gold | null |

Gold teaches nothing in Fall, so the subquery is empty → NULL.

## In `where`
```sql
select name from instructor
where salary > (select avg(salary) from instructor);   -- the standard way to compare with an aggregate
```

## Quiz
> [!question]- What happens when a scalar subquery returns two rows?
> A runtime error: *more than one row returned by a subquery used as an expression*.

> [!question]- And when it returns no rows?
> The value is **NULL**.

> [!question]- How does `select dept_name, (select count(*) … ) from department` differ from `select dept_name, count(*) from instructor group by dept_name`?
> The scalar version lists **every** department, including those with 0 instructors. The `group by` version only lists departments that have instructor rows.

## Related
- [[Scalar subquery must return at most one row]] · [[Correlated Subqueries]] · [[UPDATE]] · [[Nested Subqueries]]
