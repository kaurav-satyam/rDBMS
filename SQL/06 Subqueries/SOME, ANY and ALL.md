---
book: "6e §3.8.2"
chapter: 3
tags: [sql/subquery, sql/predicate]
aliases: [some, any, all, set comparison, greater than all, greater than some]
status: new
last_revised:
---
# SOME / ANY and ALL (Set Comparison)

> [!tldr]
> - `x op some (S)`: TRUE if the comparison holds for **at least one** value in S. **`ANY` is a synonym for `SOME`.**
> - `x op all (S)`: TRUE if the comparison holds for **every** value in S.
> - Equivalences: `= some` ≡ `in` · `<> all` ≡ `not in`.
>   But `<> some` is **not** `not in`, and `= all` is **not** `in`.
> - On an **empty** S: `all` → **TRUE**, `some` → **FALSE**.

## `> some` vs `> all`: same question, different word
Finance salaries are {90,000, 80,000}.

*Instructors earning more than **at least one** Finance instructor* (i.e. > 80,000):

```sql
select name, salary
from instructor
where salary > some (select salary from instructor where dept_name = 'Finance')
order by salary desc;
```

**Result** · 4 rows

| name | salary |
|---|---|
| Einstein | 95000.00 |
| Brandt | 92000.00 |
| Wu | 90000.00 |
| Gold | 87000.00 |

*Instructors earning more than **every** Finance instructor* (i.e. > 90,000):

```sql
select name, salary
from instructor
where salary > all (select salary from instructor where dept_name = 'Finance')
order by salary desc;
```

**Result** · 2 rows

| name | salary |
|---|---|
| Einstein | 95000.00 |
| Brandt | 92000.00 |

## Book example: department with the highest average salary
```sql
select dept_name
from instructor
group by dept_name
having avg(salary) >= all (select avg(salary)
                           from instructor
                           group by dept_name);
```

**Result** · 1 row

| dept_name |
|---|
| Physics |

`>= all` works as "is the maximum". It's useful because you can't nest aggregates (`max(avg(salary))` isn't allowed in standard SQL).

## Empty sets
```sql
select 5 > all  (select salary from instructor where dept_name = 'Astronomy') as gt_all_of_empty,
       5 > some (select salary from instructor where dept_name = 'Astronomy') as gt_some_of_empty;
```

**Result** · 1 row

| gt_all_of_empty | gt_some_of_empty |
|---|---|
| t | f |

"5 is greater than every element of the empty set" is (vacuously) TRUE. This catches people out: see [[Comparing with ALL of an empty set is TRUE]].

## Cheat table
| Write | Means | Same as |
|---|---|---|
| `= some (S)` | equal to at least one | `in (S)` |
| `<> all (S)` | different from every one | `not in (S)` |
| `> all (S)` | bigger than the max | `> (select max … )` (if S is non-empty) |
| `> some (S)` | bigger than the min | `> (select min … )` (if S is non-empty) |
| `<> some (S)` | different from **at least one** | ⚠️ *not* `not in`: TRUE whenever S has 2+ different values |

## Quiz
> [!question]- Is `ANY` the same as `ALL`?
> No. `ANY` = `SOME` = at least one; `ALL` = every one.

> [!question]- What does `salary > all (select salary from instructor where dept_name = 'Astronomy')` return for every instructor, and why?
> TRUE: Astronomy has no instructors, and `ALL` over an empty set is TRUE.

> [!question]- Which is equivalent to `NOT IN`: `<> some` or `<> all`?
> `<> all`.

## Related
- [[IN and NOT IN]] · [[Rename with AS]] (the self-join version of `> some`) · [[Predicates]] · [[Scalar Subqueries]]
