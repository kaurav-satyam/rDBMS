---
book: "6e §3.4.5"
chapter: 3
tags: [sql/query, sql/predicate]
aliases: [between, not between, row constructor, tuple comparison, row value]
status: new
last_revised:
---
# BETWEEN and Row (Tuple) Comparison

> [!tldr]
> - `x between a and b` ≡ `x >= a and x <= b`, so **both ends are included**. `not between` is the opposite.
> - Comparisons work on **tuples** too: `(a1, a2) = (b1, b2)` means `a1 = b1 and a2 = b2`. `(a1, a2) <= (b1, b2)` compares **lexicographically** (like dictionary order).

## BETWEEN (inclusive)
```sql
select name, salary
from instructor
where salary between 90000 and 100000;
```

**Result** · 3 rows

| name | salary |
|---|---|
| Wu | 90000.00 |
| Einstein | 95000.00 |
| Brandt | 92000.00 |

Wu earns exactly 90,000 and **is** included.

```sql
select name, salary
from instructor
where salary not between 60000 and 90000;
```

**Result** · 3 rows

| name | salary |
|---|---|
| Mozart | 40000.00 |
| Einstein | 95000.00 |
| Brandt | 92000.00 |

> [!warning] Order matters
> `between 100000 and 90000` returns **nothing**: the lower bound must come first. (PostgreSQL's `between symmetric` swaps them for you.)

## Tuple comparison
Book example: instructors in Biology and the courses they teach, written as one tuple comparison:

```sql
select name, course_id
from instructor, teaches
where (instructor.ID, dept_name) = (teaches.ID, 'Biology');
```

**Result** · 2 rows

| name | course_id |
|---|---|
| Crick | BIO-101 |
| Crick | BIO-301 |

This means `instructor.ID = teaches.ID and dept_name = 'Biology'`.
Tuple comparison is also what makes multi-column `IN` work: `(course_id, sec_id, semester, year) in (select …)` in [[IN and NOT IN]].

## Quiz
> [!question]- Does `salary between 60000 and 80000` include 80,000?
> Yes. Both bounds are inclusive.

> [!question]- What does `(a1, a2) < (b1, b2)` mean?
> `a1 < b1`, **or** `a1 = b1 and a2 < b2` (lexicographic order).

## Related
- [[Predicates]] · [[SELECT FROM WHERE]] · [[IN and NOT IN]]
