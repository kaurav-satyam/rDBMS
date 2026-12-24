---
book: "6e §3.7.4"
chapter: 3
tags: [sql/aggregation, sql/null, pg-differs]
aliases: [aggregates and null, every, some aggregate, bool_and, bool_or, empty set aggregation]
status: new
last_revised:
---
# Aggregation with NULL and Boolean Values

> [!tldr]
> - **All aggregates except `count(*)` ignore NULLs.**
> - On an **empty** collection (or one with only NULLs): `count` → **0**, every other aggregate → **NULL**.
> - Boolean aggregates (SQL:1999): **`every`** (TRUE if all are TRUE) and **`some`** (TRUE if at least one is). In PostgreSQL: `every` / `bool_and` and `bool_or`.

## NULLs are skipped
```sql
select count(*)              as all_rows,
       count(grade)          as rows_with_grade,
       count(distinct grade) as distinct_grades
from takes;
```

**Result** · 1 row

| all_rows | rows_with_grade | distinct_grades |
|---|---|---|
| 22 | 21 | 9 |

The ungraded row is counted by `count(*)` but not by `count(grade)`.

`avg` divides by the number of **non-NULL** values, so the average of {10, NULL, 20} is **15**, not 10:

```sql
select sum(x)   as sum_x,
       avg(x)   as avg_x,
       count(x) as count_x,
       count(*) as count_star
from (values (10), (null), (20)) as t(x);
```

**Result** · 1 row

| sum_x | avg_x | count_x | count_star |
|---|---|---|---|
| 30 | 15.0000000000000000 | 2 | 3 |

## Empty input
No instructor is in Astronomy:

```sql
select count(*)    as cnt,
       sum(salary) as total,
       avg(salary) as average,
       max(salary) as highest
from instructor
where dept_name = 'Astronomy';
```

**Result** · 1 row

| cnt | total | average | highest |
|---|---|---|---|
| 0 | null | null | null |

> [!warning] `sum` of nothing is NULL, not 0
> Use `coalesce(sum(x), 0)` when you need a number:
>
> ```sql
> select coalesce(sum(salary), 0) as total
> from instructor
> where dept_name = 'Astronomy';
> ```
>
> **Result** · 1 row
>
> | total |
> |---|
> | 0 |

## Boolean aggregates
```sql
select bool_and(salary > 50000) as every_above_50k,
       bool_or(salary > 90000)  as some_above_90k,
       every(salary > 30000)    as every_above_30k
from instructor;
```

**Result** · 1 row

| every_above_50k | some_above_90k | every_above_30k |
|---|---|---|
| f | t | t |

Mozart (40,000) makes `every_above_50k` false; Einstein and Brandt make `some_above_90k` true.

> [!info] Book vs PostgreSQL
> The book's boolean aggregates are `some` and `every`. PostgreSQL supports `every` (the same as `bool_and`) but **not** a `some(...)` aggregate, because `SOME` clashes with the `> some (subquery)` predicate. Use `bool_or`.

## Quiz
> [!question]- What does `avg(x)` return for x = {10, NULL, 20}?
> 15: NULLs are ignored, so it's (10 + 20) / 2.

> [!question]- What do `count(*)` and `sum(salary)` return for a department with no instructors?
> `count(*)` = 0; `sum(salary)` = NULL.

> [!question]- Which aggregate does **not** ignore NULLs?
> `count(*)`, because it counts rows, not values.

## Related
- [[Aggregate Functions]] · [[Aggregates ignore NULL]] · [[COUNT - rows vs values vs distinct values]] · [[NULL Cheatsheet]]
