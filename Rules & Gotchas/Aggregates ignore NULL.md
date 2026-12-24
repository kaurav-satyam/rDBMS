---
book: "6e §3.7.4"
chapter: 3
tags: [rule, sql/aggregation, sql/null]
aliases: [aggregate null, sum of empty is null, avg ignores null]
status: new
last_revised:
---
# Aggregates ignore NULL (and empty input gives NULL)

> [!important] Rule
> - `sum`, `avg`, `min`, `max`, `count(col)` **skip NULLs**. Only `count(*)` counts them.
> - With **no** non-NULL input, `count` → 0 and **all others → NULL**.

## AVG skips NULL (it doesn't treat it as 0)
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

## ✅ Need 0 instead of NULL? `coalesce`
```sql
select coalesce(sum(salary), 0) as total
from instructor
where dept_name = 'Astronomy';
```

**Result** · 1 row

| total |
|---|
| 0 |

## Related
- [[Aggregation with NULL and Boolean Values]] · [[COUNT - rows vs values vs distinct values]] · [[NULL Cheatsheet]]
