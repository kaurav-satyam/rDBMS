---
book: "6e §3.5"
chapter: 3
tags: [sql/set-ops, pg-differs]
aliases: [union, union all, intersect, intersect all, except, except all, minus, set operations]
status: new
last_revised:
---
# Set Operations: UNION, INTERSECT, EXCEPT

> [!tldr]
> | Operation | Math | Keeps | With `ALL`: a value appearing *m* times left and *n* times right appears… |
> |---|---|---|---|
> | `union` | ∪ | in **either** | **m + n** times |
> | `intersect` | ∩ | in **both** | **min(m, n)** times |
> | `except` | − | in left **but not** right | **max(0, m − n)** times |
>
> Without `ALL`, duplicates are **removed** automatically. Both sides need the **same number of columns** with compatible types.

## The two input sets
Courses offered in **Fall 2009**:
```sql
select course_id from section where semester = 'Fall' and year = 2009;
```

**Result** · 3 rows

| course_id |
|---|
| CS-101 |
| CS-347 |
| PHY-101 |

Courses offered in **Spring 2010** (CS-319 has two sections, so it appears twice):
```sql
select course_id from section where semester = 'Spring' and year = 2010;
```

**Result** · 7 rows

| course_id |
|---|
| CS-101 |
| CS-315 |
| CS-319 |
| CS-319 |
| FIN-201 |
| HIS-351 |
| MU-199 |

## UNION: offered in Fall 2009 **or** Spring 2010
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

Duplicates are gone (CS-101 once, CS-319 once). With `union all`, 3 + 7 = 10 rows:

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

## INTERSECT: offered in **both**
```sql
(select course_id from section where semester = 'Fall' and year = 2009)
intersect
(select course_id from section where semester = 'Spring' and year = 2010);
```

**Result** · 1 row

| course_id |
|---|
| CS-101 |

## EXCEPT: Fall 2009 **but not** Spring 2010
```sql
(select course_id from section where semester = 'Fall' and year = 2009)
except
(select course_id from section where semester = 'Spring' and year = 2010)
order by course_id;
```

**Result** · 2 rows

| course_id |
|---|
| CS-347 |
| PHY-101 |

## The `ALL` counting rules, verified
Left = {1, 1, 1, 2}, right = {1}. `except all` → 1 appears max(0, 3 − 1) = 2 times, and 2 once:

```sql
select x, count(*) as copies from (
    (select x from (values (1), (1), (1), (2)) as a(x))
    except all
    (select x from (values (1)) as b(x))
) as r
group by x order by x;
```

**Result** · 2 rows

| x | copies |
|---|---|
| 1 | 2 |
| 2 | 1 |

Left = {1, 1, 1, 2}, right = {1, 1, 3}. `intersect all` → 1 appears min(3, 2) = 2 times:

```sql
select x, count(*) as copies from (
    (select x from (values (1), (1), (1), (2)) as a(x))
    intersect all
    (select x from (values (1), (1), (3)) as b(x))
) as r
group by x order by x;
```

**Result** · 1 row

| x | copies |
|---|---|
| 1 | 2 |

> [!info] Book vs PostgreSQL
> - PostgreSQL supports all six forms (`union [all]`, `intersect [all]`, `except [all]`).
> - **Oracle** writes `except` as **`minus`**; older MySQL had no `intersect`/`except` (added in 8.0.31).
> - `order by` at the end sorts the **combined** result (as in the examples above).

## Quiz
> [!question]- A value appears 3 times on the left and 1 time on the right. How often does it appear in `union all`, `intersect all`, `except all`?
> 4 times, 1 time, 2 times.

> [!question]- Does `union` keep duplicates?
> No. Use `union all` to keep them.

> [!question]- Write "courses offered in Fall 2009 but not Spring 2010" without `except`.
> With `not in`: `… where semester = 'Fall' and year = 2009 and course_id not in (select course_id from section where semester = 'Spring' and year = 2010)` ([[IN and NOT IN]]).

## Related
- [[UNION removes duplicates]] · [[IN and NOT IN]] · [[EXISTS and NOT EXISTS]] · [[Relational Operations]]
