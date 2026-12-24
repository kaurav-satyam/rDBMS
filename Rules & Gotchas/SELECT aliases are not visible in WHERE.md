---
book: "6e §3.4.1"
chapter: 3
tags: [rule, sql/query, pg-differs]
aliases: [column alias in where, alias does not exist]
status: new
last_revised:
---
# SELECT aliases are not visible in WHERE

> [!important] Rule
> A column alias defined in `select` (`… as new_salary`) **can't** be used in `WHERE` (or `HAVING`), because those clauses run **before** `select`. It **can** be used in `ORDER BY`.

## ❌ Wrong
```sql
select name, salary * 1.1 as new_salary
from instructor
where new_salary > 90000;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: column "new_salary" does not exist
> ```

## ✅ Repeat the expression
```sql
select name, salary * 1.1 as new_salary
from instructor
where salary * 1.1 > 90000;
```

**Result** · 4 rows

| name | new_salary |
|---|---|
| Wu | 99000.000 |
| Einstein | 104500.000 |
| Gold | 95700.000 |
| Brandt | 101200.000 |

## ✅ ORDER BY can use the alias
```sql
select name, salary * 1.1 as new_salary
from instructor
where dept_name = 'Physics'
order by new_salary desc;
```

**Result** · 2 rows

| name | new_salary |
|---|---|
| Einstein | 104500.000 |
| Gold | 95700.000 |

## Why
Logical order: `FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY` ([[SQL Logical Query Order]]). When `WHERE` runs, the alias doesn't exist yet. Alternatives: repeat the expression, or compute it in a [[Subqueries in FROM|subquery in FROM]] or a [[WITH Clause]].

> [!info] PostgreSQL
> PostgreSQL also accepts output aliases in `GROUP BY` (an extension), but never in `WHERE` or `HAVING`.

## Related
- [[Rename with AS]] · [[SQL Logical Query Order]] · [[ORDER BY]]
