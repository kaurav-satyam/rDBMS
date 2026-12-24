---
book: "6e §3.4.1"
chapter: 3
tags: [sql/query]
aliases: [as, rename, alias, table alias, column alias, tuple variable, correlation name, self join]
status: new
last_revised:
---
# Rename with AS

> [!tldr]
> `old_name as new_name` works for **columns** (in `select`) and **relations** (in `from`).
> A renamed relation is called a **tuple variable**, **correlation name**, or **table alias**. You need one to compare **two tuples of the same relation** (a self-join).

## Why rename?
1. Two relations in `from` have the same attribute name, so the output would have duplicate column names.
2. An arithmetic expression has no name (`salary * 1.1` → `?column?`).
3. You want a different result header.
4. You need **two copies of the same relation** (self-join).

## Column and table aliases
```sql
select T.name as instructor_name, S.course_id
from instructor as T, teaches as S
where T.ID = S.ID
  and T.dept_name = 'Comp. Sci.';
```

**Result** · 8 rows

| instructor_name | course_id |
|---|---|
| Srinivasan | CS-101 |
| Srinivasan | CS-315 |
| Srinivasan | CS-347 |
| Katz | CS-101 |
| Katz | CS-319 |
| Brandt | CS-190 |
| Brandt | CS-190 |
| Brandt | CS-319 |

## Self-join: compare tuples of the same relation
Book example: *names of all instructors whose salary is greater than **at least one** instructor in Biology.*

```sql
select distinct T.name
from instructor as T, instructor as S
where T.salary > S.salary
  and S.dept_name = 'Biology'
order by T.name;
```

**Result** · 7 rows

| name |
|---|
| Brandt |
| Einstein |
| Gold |
| Katz |
| Kim |
| Singh |
| Wu |

`T` and `S` are two independent "cursors" over `instructor`. Crick (Biology, 72,000) is the only `S`, so everyone earning more than 72,000 qualifies. The same query written with a subquery: [[SOME, ANY and ALL]].

> [!info] Book vs PostgreSQL
> - The keyword `as` is optional for **both** column and table aliases in PostgreSQL: `from instructor T` works.
> - **Oracle** does *not* accept `as` before a table alias (the book mentions this).
> - A column alias can't be used in `where` ([[SELECT aliases are not visible in WHERE]]), but it **can** be used in `order by`.

## Quiz
> [!question]- Why do we need `T` and `S` in the "salary greater than some Biology instructor" query?
> We compare two **different** tuples of the **same** relation, so each needs its own name.

> [!question]- What are the three names the book uses for an identifier like `T` in `instructor as T`?
> Tuple variable, correlation name, table alias.

## Related
- [[SELECT FROM WHERE]] · [[Correlated Subqueries]] · [[SOME, ANY and ALL]] · [[SELECT aliases are not visible in WHERE]]
