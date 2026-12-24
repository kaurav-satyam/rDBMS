---
book: "6e §3.8.5"
chapter: 3
tags: [rule, sql/subquery, pg-differs]
aliases: [derived table alias, subquery in from must have an alias]
status: new
last_revised:
---
# Subquery in FROM needs an alias

> [!important] Rule
> Give every subquery in `FROM` a name: `from (select …) as t`. The SQL standard, the book, MySQL and PostgreSQL ≤ 15 **require** it. PostgreSQL 16+ makes it optional, but write it anyway.

## ✅ The book's style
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

## PostgreSQL 18 accepts it without an alias
```sql
select *
from (select dept_name from department where budget > 90000);
```

**Result** · 2 rows

| dept_name |
|---|
| Comp. Sci. |
| Finance |

On PostgreSQL ≤ 15 or MySQL the same query fails ("subquery in FROM must have an alias" / "Every derived table must have its own alias").

## Why name it anyway
- **portable** across databases and versions;
- you need the name to refer to its columns (`dept_avg.avg_salary`) or join it.

## Related
- [[Subqueries in FROM]] · [[WITH Clause]]
