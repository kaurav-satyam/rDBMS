---
book: "6e §3.5"
chapter: 3
tags: [rule, sql/set-ops]
aliases: [union vs union all, set operations remove duplicates]
status: new
last_revised:
---
# UNION removes duplicates: use UNION ALL to keep them

> [!important] Rule
> `union`, `intersect` and `except` **eliminate duplicates** (they're set operations). Add **`all`** to keep them. Unlike `select`, which keeps duplicates by default.

## `union`: 8 rows
```sql
(select course_id from section where semester = 'Fall' and year = 2009)
union
(select course_id from section where semester = 'Spring' and year = 2010)
order by course_id;
```

**Result** · 8 rows

| course_id |
|---|
| CS-101 |
| CS-315 |
| CS-319 |
| CS-347 |
| FIN-201 |
| HIS-351 |
| MU-199 |
| PHY-101 |

## `union all`: 10 rows
```sql
(select course_id from section where semester = 'Fall' and year = 2009)
union all
(select course_id from section where semester = 'Spring' and year = 2010)
order by course_id;
```

**Result** · 10 rows

| course_id |
|---|
| CS-101 |
| CS-101 |
| CS-315 |
| CS-319 |
| CS-319 |
| CS-347 |
| FIN-201 |
| HIS-351 |
| MU-199 |
| PHY-101 |

## Why it matters
- **Counting**: if you `count(*)` over a union, removed duplicates change the answer.
- **Speed**: `union` has to sort or hash to remove duplicates; `union all` doesn't. Use `union all` when duplicates are impossible or wanted.

## Related
- [[Set Operations]] · [[SELECT FROM WHERE]] (`distinct` vs `all`)
