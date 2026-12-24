---
book: "6e §3.7.1"
chapter: 3
tags: [sql/aggregation]
aliases: [aggregate, avg, min, max, sum, count, count distinct, count star]
status: new
last_revised:
---
# Aggregate Functions

> [!tldr]
> Aggregate functions take a **collection** (set or multiset) of values and return **one value**.
> The five standard ones: **`avg`, `min`, `max`, `sum`, `count`**. `sum` and `avg` need numbers; the others also work on strings and dates.
> - `count(*)` counts **rows**; `count(col)` counts **non-NULL values**; `count(distinct col)` counts **distinct non-NULL values**.
> - Aggregates **can't appear in `WHERE`**. Use `HAVING` or a subquery.

## Basic aggregation
Average salary in Comp. Sci. (65,000 + 75,000 + 92,000) / 3:

```sql
select avg(salary) as avg_salary
from instructor
where dept_name = 'Comp. Sci.';
```

**Result** · 1 row

| avg_salary |
|---|
| 77333.333333333333 |

All five at once:

```sql
select count(*)               as n,
       sum(salary)            as total,
       round(avg(salary), 2)  as average,
       min(salary)            as lowest,
       max(salary)            as highest
from instructor;
```

**Result** · 1 row

| n | total | average | lowest | highest |
|---|---|---|---|---|
| 12 | 898000.00 | 74833.33 | 40000.00 | 95000.00 |

## `count(*)`, `count(col)`, `count(distinct col)`
How many instructors teach in Spring 2010? Katz teaches two sections, so he would be counted twice without `distinct`:

```sql
select count(ID)          as teaching_rows,
       count(distinct ID) as distinct_instructors
from teaches
where semester = 'Spring' and year = 2010;
```

**Result** · 1 row

| teaching_rows | distinct_instructors |
|---|---|
| 7 | 6 |

```sql
select count(*) as courses from course;
```

**Result** · 1 row

| courses |
|---|
| 13 |

> [!note] Book rule
> `count(*)` **can't** be combined with `distinct`. Write `count(distinct col)` instead. (`count(distinct *)` is a syntax error.)

## Aggregates are not allowed in WHERE
"Instructors earning more than the average":

```sql
select name
from instructor
where salary > avg(salary);
```

> [!failure] PostgreSQL error
> ```text
> ERROR: aggregate functions are not allowed in WHERE
> ```

`WHERE` is evaluated row by row, **before** any aggregate is computed ([[SQL Logical Query Order]]). Compute the aggregate in a **subquery** instead: `where salary > (select avg(salary) from instructor)`. The same pattern finds the highest-paid instructor:

```sql
select name, salary
from instructor
where salary = (select max(salary) from instructor);
```

**Result** · 1 row

| name | salary |
|---|---|
| Einstein | 95000.00 |

See [[Scalar Subqueries]].

## Quiz
> [!question]- What's the difference between `count(*)`, `count(grade)` and `count(distinct grade)` on `takes`?
> 22 rows, 21 non-NULL grades, 9 distinct grades ([[Aggregation with NULL and Boolean Values]]).

> [!question]- Why does `where salary > avg(salary)` fail?
> `WHERE` filters individual rows before any grouping or aggregation happens. Use a subquery or `HAVING`.

> [!question]- Which aggregate functions work on non-numeric data?
> `min`, `max`, `count` (e.g. `min(name)` gives the alphabetically first name).

## Related
- [[GROUP BY]] · [[HAVING]] · [[Aggregation with NULL and Boolean Values]] · [[COUNT - rows vs values vs distinct values]] · [[Aggregates ignore NULL]]
