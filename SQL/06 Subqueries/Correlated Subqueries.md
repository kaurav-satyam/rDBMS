---
book: "6e §3.8.3"
chapter: 3
tags: [sql/subquery]
aliases: [correlated subquery, correlation name, correlation variable, outer reference]
status: new
last_revised:
---
# Correlated Subqueries

> [!tldr]
> A subquery is **correlated** when it uses an attribute of the **outer** query (via a *correlation name*, e.g. `I.dept_name`).
> Conceptually it's **re-evaluated for every outer row**. The optimizer often rewrites it as a join, but that's how to *think* about it.

## Example: instructors earning more than their department's average
```sql
select name, dept_name, salary
from instructor as I
where salary > (select avg(salary)
                from instructor as J
                where J.dept_name = I.dept_name)
order by dept_name;
```

**Result** · 4 rows

| name | dept_name | salary |
|---|---|---|
| Brandt | Comp. Sci. | 92000.00 |
| Wu | Finance | 90000.00 |
| Califieri | History | 62000.00 |
| Einstein | Physics | 95000.00 |

For each instructor `I`, the subquery computes the average salary of **`I`'s department**: `J.dept_name = I.dept_name` is the correlation. Biology, Elec. Eng. and Music have a single instructor, who can't be above their own average.

## Uncorrelated vs correlated
| | Uncorrelated | Correlated |
|---|---|---|
| Refers to outer query? | no | yes |
| Can be evaluated once? | yes | conceptually once **per outer row** |
| Example | `salary > (select avg(salary) from instructor)` | `salary > (select avg(salary) from instructor J where J.dept_name = I.dept_name)` |

## Where you'll meet them
- `exists` / `not exists` ([[EXISTS and NOT EXISTS]])
- scalar subqueries in `select` ([[Scalar Subqueries]])
- `lateral` subqueries in `from` ([[Subqueries in FROM]])
- `update … set x = (select … where … = outer.key)` ([[UPDATE]])

> [!tip] Spotting correlation
> Look for a table alias used inside the subquery but **defined outside** it.

## Quiz
> [!question]- In the "above department average" query, what makes the subquery correlated?
> `J.dept_name = I.dept_name`: `I` is defined in the outer query.

> [!question]- Why must the outer and inner `instructor` have different aliases here?
> Otherwise `dept_name = dept_name` would refer to the inner table on both sides (innermost scope wins) and always be true.

## Related
- [[Nested Subqueries]] · [[Rename with AS]] · [[EXISTS and NOT EXISTS]] · [[Scalar Subqueries]]
