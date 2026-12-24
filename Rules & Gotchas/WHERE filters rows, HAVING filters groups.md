---
book: "6e §3.7.3"
chapter: 3
tags: [rule, sql/aggregation]
aliases: [where vs having, aggregate in where, aggregate functions are not allowed in WHERE]
status: new
last_revised:
---
# WHERE filters rows, HAVING filters groups

> [!important] Rule
> `WHERE` runs **before** grouping, on single rows, so it **can't use aggregates**. `HAVING` runs **after** grouping, on groups, so it **can**.

## ❌ Wrong: aggregate in WHERE
```sql
select dept_name, avg(salary)
from instructor
where avg(salary) > 42000
group by dept_name;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: aggregate functions are not allowed in WHERE
> ```

## ✅ Right
```sql
select dept_name, avg(salary) as avg_salary
from instructor
group by dept_name
having avg(salary) > 42000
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

## Both together
Row conditions go in `where`, group conditions in `having`:

```sql
select dept_name, count(*) as well_paid
from instructor
where salary > 70000          -- 1) filter ROWS first
group by dept_name
having count(*) >= 2          -- 2) then filter GROUPS
order by dept_name;
```

**Result** · 3 rows

| dept_name | well_paid |
|---|---|
| Comp. Sci. | 2 |
| Finance | 2 |
| Physics | 2 |

> [!tip] Performance habit
> Put every condition that *can* go in `WHERE` there. Filtering rows early means fewer rows to group.

## Related
- [[HAVING]] · [[SQL Logical Query Order]] · [[Aggregate Functions]]
