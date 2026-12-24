---
book: "6e §3.8.7"
chapter: 3
tags: [rule, sql/subquery]
aliases: [more than one row returned by a subquery used as an expression]
status: new
last_revised:
---
# A scalar subquery must return at most one row

> [!important] Rule
> A subquery used as a **value** must return **≤ 1 row with 1 column**. Two or more rows is a **runtime error**; zero rows gives **NULL**.

## ❌ Several rows
```sql
select name,
       (select course_id from teaches where teaches.ID = instructor.ID) as course
from instructor;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: more than one row returned by a subquery used as an expression
> ```

## ✅ Zero rows → NULL (Gold)
```sql
select name,
       (select course_id
        from teaches
        where teaches.ID = instructor.ID and semester = 'Fall') as fall_course
from instructor
where dept_name = 'Physics';
```

**Result** · 2 rows

| name | fall_course |
|---|---|
| Einstein | PHY-101 |
| Gold | null |

## Fixes
- Make the subquery match one row (add conditions on a key).
- Aggregate it: `(select count(*) …)`, `(select max(course_id) …)`.
- If you really want all the values, use a **join** instead.

> [!note] Runtime, not compile time
> The error happens only when the data produces 2+ rows, so a query can work for months and then fail. Use aggregates or key conditions so it can't happen.

## Related
- [[Scalar Subqueries]] · [[Correlated Subqueries]]
