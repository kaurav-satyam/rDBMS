---
book: "6e §3.4.4"
chapter: 3
tags: [sql/query, pg-differs]
aliases: [order by, sort, asc, desc, nulls first, nulls last]
status: new
last_revised:
---
# ORDER BY

> [!tldr]
> `order by A1 [asc|desc], A2 [asc|desc], …`. Ascending (`asc`) is the **default**. Later attributes break ties in earlier ones.
> **Without `order by`, row order is not guaranteed**, even if it looks stable.

## Single attribute
```sql
select name
from instructor
where dept_name = 'Physics'
order by name;
```

**Result** · 2 rows

| name |
|---|
| Einstein |
| Gold |

## Several attributes: ties
Book example: salary **descending**, ties broken by name **ascending** (Kim and Singh both earn 80,000):

```sql
select name, dept_name, salary
from instructor
order by salary desc, name asc;
```

**Result** · 12 rows

| name | dept_name | salary |
|---|---|---|
| Einstein | Physics | 95000.00 |
| Brandt | Comp. Sci. | 92000.00 |
| Wu | Finance | 90000.00 |
| Gold | Physics | 87000.00 |
| Kim | Elec. Eng. | 80000.00 |
| Singh | Finance | 80000.00 |
| Katz | Comp. Sci. | 75000.00 |
| Crick | Biology | 72000.00 |
| Srinivasan | Comp. Sci. | 65000.00 |
| Califieri | History | 62000.00 |
| El Said | History | 60000.00 |
| Mozart | Music | 40000.00 |

## Where do NULLs go?
```sql
select ID, course_id, grade
from takes
where ID = '98988'
order by grade;          -- ascending: NULL comes LAST in PostgreSQL
```

**Result** · 2 rows

| id | course_id | grade |
|---|---|---|
| 98988 | BIO-101 | A |
| 98988 | BIO-301 | null |

```sql
select ID, course_id, grade
from takes
where ID = '98988'
order by grade desc;     -- descending: NULL comes FIRST in PostgreSQL
```

**Result** · 2 rows

| id | course_id | grade |
|---|---|---|
| 98988 | BIO-301 | null |
| 98988 | BIO-101 | A |

> [!info] Book vs PostgreSQL
> - The book doesn't fix where NULLs sort; it varies by system.
> - **PostgreSQL**: NULLs count as *larger* than any value, so they come **last in `asc`** and **first in `desc`**. Override with `nulls first` / `nulls last`.
> - PostgreSQL also lets you `order by` a select-list **alias** or **position** (`order by 2`), and adds `limit n` / `fetch first n rows only` (standard) to keep the top *n* rows.

## Quiz
> [!question]- Is `asc` or `desc` the default?
> `asc` (ascending).

> [!question]- You run `select name from instructor` twice and get the same order. Can you rely on it?
> No. Only `order by` guarantees an order.

> [!question]- In PostgreSQL, where does a NULL grade appear with `order by grade desc`?
> **First**. NULLs sort as the largest value; use `nulls last` to change that.

## Related
- [[SELECT FROM WHERE]] · [[SQL Logical Query Order]] · [[NULL Values]]
