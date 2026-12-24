---
book: "6e §3.8.5"
chapter: 3
tags: [sql/subquery, pg-differs]
aliases: [derived table, inline view, subquery in from, lateral]
status: new
last_revised:
---
# Subqueries in FROM (Derived Tables)

> [!tldr]
> Any `select-from-where` returns a relation, so it can appear in `FROM` like a table: `from (select …) as name`.
> Typical use: **aggregate first, then filter or aggregate again** without `HAVING` or nested aggregates.
> A `from` subquery can't see other `from` items **unless** it's marked **`lateral`** (SQL:2003).

## Book example: HAVING without HAVING
*Average salary of departments where it's above 42,000:*

```sql
select dept_name, avg_salary
from (select dept_name, avg(salary) as avg_salary
      from instructor
      group by dept_name) as dept_avg
where avg_salary > 42000
order by dept_name;
```

**Result** · 6 rows

| dept_name | avg_salary |
|---|---|
| Biology | 72000.000000000000 |
| Comp. Sci. | 77333.333333333333 |
| Elec. Eng. | 80000.000000000000 |
| Finance | 85000.000000000000 |
| History | 61000.000000000000 |
| Physics | 91000.000000000000 |

The same result as `group by … having avg(salary) > 42000` ([[HAVING]]), but now `avg_salary` is an ordinary column you can filter on.

## Book example: aggregate of an aggregate
*Maximum, across departments, of the total salary:* you can't write `max(sum(salary))`, so:

```sql
select max(tot_salary) as max_total
from (select dept_name, sum(salary) as tot_salary
      from instructor
      group by dept_name) as dept_total;
```

**Result** · 1 row

| max_total |
|---|
| 232000.00 |

## LATERAL: let the subquery see earlier tables
*Each instructor's salary next to their department's average:*

```sql
select I1.name, I1.salary, d.avg_salary
from instructor as I1,
     lateral (select avg(I2.salary) as avg_salary
              from instructor as I2
              where I2.dept_name = I1.dept_name) as d
where I1.dept_name in ('Physics', 'History')
order by I1.name;
```

**Result** · 4 rows

| name | salary | avg_salary |
|---|---|---|
| Califieri | 62000.00 | 61000.000000000000 |
| Einstein | 95000.00 | 91000.000000000000 |
| El Said | 60000.00 | 61000.000000000000 |
| Gold | 87000.00 | 91000.000000000000 |

Without `lateral`, the subquery couldn't refer to `I1`.

## The alias
```sql
select *
from (select dept_name from department where budget > 90000);
```

**Result** · 2 rows

| dept_name |
|---|
| Comp. Sci. |
| Finance |

> [!info] Book vs PostgreSQL
> - **SQL standard / book / PostgreSQL ≤ 15 / MySQL**: a subquery in `FROM` **must** have an alias (`as dept_avg`).
> - **PostgreSQL 16+** (your lab runs 18): the alias is **optional**, which is why the query above works.
> - Always write the alias anyway; it's portable and you need it to refer to columns. See [[Subquery in FROM needs an alias]].
> - Oracle doesn't allow `as` before the alias: `(select …) dept_avg`.

## Quiz
> [!question]- How do you find the maximum of per-department total salaries?
> Compute the totals in a `from` subquery and apply `max` in the outer query.

> [!question]- What does `lateral` allow?
> A `from` subquery to refer to attributes of `from` items listed **before** it.

## Related
- [[WITH Clause]] (a more readable version) · [[HAVING]] · [[Nested Subqueries]]
