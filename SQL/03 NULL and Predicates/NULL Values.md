---
book: "6e §3.6"
chapter: 3
tags: [sql/null]
aliases: [null, is null, is not null, coalesce, null arithmetic, null comparison]
status: new
last_revised:
---
# NULL Values

> [!tldr]
> NULL means **unknown or nonexistent**. It's not zero and not an empty string.
> - **Arithmetic** with NULL gives **NULL** (`5 + null = null`).
> - **Comparison** with NULL gives **UNKNOWN** (`null = null` is UNKNOWN, not TRUE).
> - `WHERE` keeps only TRUE rows, so **test for NULL with `IS NULL` / `IS NOT NULL`**, never `= NULL`.
> - But `DISTINCT`, `GROUP BY` and set operations treat two NULLs as **the same** value.

## Arithmetic and comparison
```sql
select 5 + null      as five_plus_null,
       null * 0      as null_times_zero,
       null = null   as null_equals_null,
       null <> 1     as null_not_equal_1,
       null is null  as null_is_null;
```

**Result** · 1 row

| five_plus_null | null_times_zero | null_equals_null | null_not_equal_1 | null_is_null |
|---|---|---|---|---|
| null | null | null | null | t |

(`null` in the output is a NULL value, which PostgreSQL also uses for UNKNOWN booleans.)

## Finding NULLs: `= null` vs `is null`
The sample data has one ungraded row (Tanaka, BIO-301).

❌ `= null` never matches anything:

```sql
select ID, course_id
from takes
where grade = null;
```

**Result** · 0 rows (empty)

| id | course_id |
|---|---|

✅ `is null`:

```sql
select ID, course_id, sec_id, semester, year
from takes
where grade is null;
```

**Result** · 1 row

| id | course_id | sec_id | semester | year |
|---|---|---|---|---|
| 98988 | BIO-301 | 1 | Summer | 2010 |

## NULL rows silently vanish from `<>` too
```sql
select (select count(*) from takes)                    as total_rows,
       (select count(*) from takes where grade = 'A')  as grade_a,
       (select count(*) from takes where grade <> 'A') as grade_not_a;
```

**Result** · 1 row

| total_rows | grade_a | grade_not_a |
|---|---|---|
| 22 | 7 | 14 |

7 + 14 = 21, not 22. The NULL-grade row is neither `= 'A'` nor `<> 'A'`: both comparisons are UNKNOWN. To include it: `where grade <> 'A' or grade is null`.

## Where NULLs *are* treated as equal
"Two tuples are duplicates if they agree on every attribute, **even when both values are null**" (§3.6). So `distinct`, `group by` and `union`/`intersect`/`except` put all NULLs together in one group:

```sql
select grade, count(*) as n
from takes
group by grade
order by grade;
```

**Result** · 10 rows

| grade | n |
|---|---|
| A | 7 |
| A- | 3 |
| B | 3 |
| B+ | 2 |
| B- | 1 |
| C | 2 |
| C+ | 1 |
| C- | 1 |
| F | 1 |
| null | 1 |

## Replace NULL with a value: `coalesce`
```sql
select ID, course_id, coalesce(grade, 'not graded') as grade
from takes
where ID = '98988';
```

**Result** · 2 rows

| id | course_id | grade |
|---|---|---|
| 98988 | BIO-101 | A |
| 98988 | BIO-301 | not graded |

> [!tip] Book advice
> NULLs complicate everything, so avoid them in your design where possible (use `not null` constraints). See [[Domain and Atomicity]] and [[NOT NULL Constraint]].

## Quiz
> [!question]- What do `5 + null` and `null = null` return?
> `5 + null` → NULL. `null = null` → UNKNOWN (shown as null), **not** TRUE.

> [!question]- Why does `where grade = null` return no rows even though a NULL grade exists?
> The comparison is UNKNOWN for every row, and `WHERE` keeps only TRUE. Use `grade is null`.

> [!question]- Does `select distinct grade from takes` return one NULL or several?
> One. Duplicate elimination treats NULLs as equal.

## Related
- [[Three-Valued Logic]] · [[NULL Cheatsheet]] · [[Never compare with = NULL]] · [[NOT IN with a NULL returns nothing]] · [[Aggregates ignore NULL]]
