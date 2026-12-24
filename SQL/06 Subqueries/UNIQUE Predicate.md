---
book: "6e §3.8.4"
chapter: 3
tags: [sql/subquery, sql/predicate, pg-differs]
aliases: [unique predicate, not unique, test for absence of duplicate tuples]
status: new
last_revised:
---
# UNIQUE Predicate (Test for Absence of Duplicates)

> [!tldr]
> `unique (subquery)`: TRUE if the subquery's result has **no duplicate rows** (TRUE for an empty result too). `not unique` is the opposite.
> ⚠️ **PostgreSQL doesn't implement it.** Use `count(*)` with a subquery, or `group by … having count(*) > 1`.

## Book example
*Courses offered **at most once** in 2009:*
```sql
select T.course_id
from course as T
where unique (select R.course_id
              from section as R
              where T.course_id = R.course_id and R.year = 2009);
```

In PostgreSQL:

```sql
select T.course_id
from course as T
where unique (select R.course_id
              from section as R
              where T.course_id = R.course_id and R.year = 2009);
```

> [!failure] PostgreSQL error
> ```text
> ERROR: UNIQUE predicate is not yet implemented
> ```

## Workaround with `count`
`unique (…)` ≈ `1 >= (select count(…) …)`. The opposite question, *courses offered **at least twice** in 2009* (`not unique`):

```sql
-- "NOT UNIQUE": courses offered at least twice in 2009
select T.course_id
from course as T
where 1 < (select count(R.course_id)
           from section as R
           where T.course_id = R.course_id and R.year = 2009);
```

**Result** · 1 row

| course_id |
|---|
| CS-190 |

CS-190 had sections 1 and 2 in Spring 2009. For "at most once", flip the test to `1 >= (select count(R.course_id) …)`.

> [!note] Subtle NULL rule (book)
> `unique` treats tuples containing NULLs as **not equal** (because `null = null` isn't TRUE), so `unique` can be TRUE even if the result has two identical-looking rows with NULLs. The `count` workaround isn't exactly the same in that edge case.

## Quiz
> [!question]- What does `unique` return for an empty subquery result?
> TRUE.

> [!question]- How do you test "at most one" in PostgreSQL?
> `1 >= (select count(*) from … where <correlation>)`.

## Related
- [[Nested Subqueries]] · [[UNIQUE Constraint]] (a different thing: a table constraint) · [[Scalar Subqueries]]
