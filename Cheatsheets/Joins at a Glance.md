---
book: "6e §3.3, §4.1"
chapter: 4
tags: [cheatsheet, sql/join]
aliases: [join cheatsheet, join diagram, join comparison]
status: new
last_revised:
---
# Joins at a Glance

> [!tldr]
> Two tiny tables joined on `k`. Key `a` exists only on the left, `d` only on the right, `b` and `c` in both.
> **inner** = b, c · **left** = a, b, c · **right** = b, c, d · **full** = a, b, c, d · **cross** = 3 × 3 = 9 pairs.

## The inputs
```sql
select * from (values ('a', 1), ('b', 2), ('c', 3)) as l(k, left_val)
order by k;
select * from (values ('b', 20), ('c', 30), ('d', 40)) as r(k, right_val)
order by k;
```

**Result** · 3 rows

| k | left_val |
|---|---|
| a | 1 |
| b | 2 |
| c | 3 |

**Result** · 3 rows

| k | right_val |
|---|---|
| b | 20 |
| c | 30 |
| d | 40 |

## INNER JOIN: matches only
```sql
select * from (values ('a', 1), ('b', 2), ('c', 3)) as l(k, left_val)
inner join (values ('b', 20), ('c', 30), ('d', 40)) as r(k, right_val) using (k)
order by k;
```

**Result** · 2 rows

| k | left_val | right_val |
|---|---|---|
| b | 2 | 20 |
| c | 3 | 30 |

## LEFT OUTER JOIN: all left rows
```sql
select * from (values ('a', 1), ('b', 2), ('c', 3)) as l(k, left_val)
left outer join (values ('b', 20), ('c', 30), ('d', 40)) as r(k, right_val) using (k)
order by k;
```

**Result** · 3 rows

| k | left_val | right_val |
|---|---|---|
| a | 1 | null |
| b | 2 | 20 |
| c | 3 | 30 |

## RIGHT OUTER JOIN: all right rows
```sql
select * from (values ('a', 1), ('b', 2), ('c', 3)) as l(k, left_val)
right outer join (values ('b', 20), ('c', 30), ('d', 40)) as r(k, right_val) using (k)
order by k;
```

**Result** · 3 rows

| k | left_val | right_val |
|---|---|---|
| b | 2 | 20 |
| c | 3 | 30 |
| d | null | 40 |

## FULL OUTER JOIN: all rows from both
```sql
select * from (values ('a', 1), ('b', 2), ('c', 3)) as l(k, left_val)
full outer join (values ('b', 20), ('c', 30), ('d', 40)) as r(k, right_val) using (k)
order by k;
```

**Result** · 4 rows

| k | left_val | right_val |
|---|---|---|
| a | 1 | null |
| b | 2 | 20 |
| c | 3 | 30 |
| d | null | 40 |

## CROSS JOIN: every pair
```sql
select count(*) as cross_join_rows
from (values ('a'), ('b'), ('c')) as l(k)
cross join (values ('b'), ('c'), ('d')) as r(k);
```

**Result** · 1 row

| cross_join_rows |
|---|
| 9 |

## Join types × join conditions (book §4.1.3)
|  | `natural` | `using (k)` | `on l.k = r.k` |
|---|---|---|---|
| **inner** | `l natural join r` | `l join r using (k)` | `l join r on l.k = r.k` |
| **left outer** | `l natural left outer join r` | `l left join r using (k)` | `l left join r on l.k = r.k` |
| **right outer** | `l natural right outer join r` | `l right join r using (k)` | `l right join r on l.k = r.k` |
| **full outer** | `l natural full outer join r` | `l full join r using (k)` | `l full join r on l.k = r.k` |

With `natural` or `using`, `k` appears **once**; with `on`, both `l.k` and `r.k` appear (in `select *`).

## Common recipes
| Need | Pattern |
|---|---|
| rows of A **with** a match in B | `A join B on …` or `where exists (…)` |
| rows of A **without** a match in B (anti-join) | `A left join B on … where B.key is null` or `where not exists (…)` |
| count children including 0 | `A left join B … group by A.key` + `count(B.col)` ([[COUNT - rows vs values vs distinct values]]) |
| filter the optional side | put the filter in `ON` ([[ON vs WHERE in outer joins]]) |

## Related
- [[Joins]] · [[Outer Joins]] · [[Join Conditions - ON and USING]] · [[Natural Join]]
