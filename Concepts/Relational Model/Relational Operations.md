---
book: "6e §2.6"
chapter: 2
tags: [concept/relational-model]
aliases: [relational algebra, select operation, project operation, natural join operation, cartesian product, sigma, pi, relational operators]
status: new
last_revised:
---
# Relational Operations

> [!tldr]
> Relational operations take **relations as input and return a relation**, so they can be **composed**.
>
> | Symbol | Name | Does | SQL twin |
> |---|---|---|---|
> | **σ** (sigma) | Selection | keep tuples satisfying a predicate | `WHERE` |
> | **Π** (pi) | Projection | keep chosen attributes, **remove duplicates** | `SELECT DISTINCT cols` |
> | **⋈** | Natural join | pair tuples that agree on *all* common attributes | `NATURAL JOIN` |
> | **×** | Cartesian product | all pairs of tuples | `FROM r1, r2` / `CROSS JOIN` |
> | **∪ ∩ −** | Union, intersection, set difference | set operations on compatible relations | `UNION` / `INTERSECT` / `EXCEPT` |

## σ: Selection
$\sigma_{salary > 85000}(instructor)$

```sql
select * from instructor
where salary > 85000;
```

**Result** · 4 rows

| id | name | dept_name | salary |
|---|---|---|---|
| 12121 | Wu | Finance | 90000.00 |
| 22222 | Einstein | Physics | 95000.00 |
| 33456 | Gold | Physics | 87000.00 |
| 83821 | Brandt | Comp. Sci. | 92000.00 |

Predicates can use `= ≠ < ≤ > ≥` combined with `∧` (and), `∨` (or), `¬` (not): $\sigma_{dept\_name = "Physics" \wedge salary > 90000}(instructor)$.

## Π: Projection
$\Pi_{dept\_name}(instructor)$. In relational algebra the result is a **set**, so the duplicate "Comp. Sci." rows collapse into one:

```sql
select distinct dept_name
from instructor
order by dept_name;
```

**Result** · 7 rows

| dept_name |
|---|
| Biology |
| Comp. Sci. |
| Elec. Eng. |
| Finance |
| History |
| Music |
| Physics |

> [!warning] Π removes duplicates; `SELECT` doesn't
> In SQL you must write `DISTINCT` to get Π's behaviour. Plain `select dept_name from instructor` returns 12 rows ([[SELECT FROM WHERE]]).

## ⋈: Natural join
$instructor \bowtie department$ pairs each instructor with the department tuple that has the **same `dept_name`**. Here projected onto name, dept_name and building:

```sql
select name, dept_name, building
from instructor natural join department
order by name;
```

**Result** · 12 rows

| name | dept_name | building |
|---|---|---|
| Brandt | Comp. Sci. | Taylor |
| Califieri | History | Painter |
| Crick | Biology | Watson |
| Einstein | Physics | Watson |
| El Said | History | Painter |
| Gold | Physics | Watson |
| Katz | Comp. Sci. | Taylor |
| Kim | Elec. Eng. | Taylor |
| Mozart | Music | Packard |
| Singh | Finance | Painter |
| Srinivasan | Comp. Sci. | Taylor |
| Wu | Finance | Painter |

## ×: Cartesian product
$instructor \times teaches$ pairs **every** instructor with **every** teaches tuple, matching or not: 12 × 15 rows.

```sql
select count(*) as instructor_rows,
       (select count(*) from teaches) as teaches_rows,
       (select count(*) from instructor cross join teaches) as product_rows
from instructor;
```

**Result** · 1 row

| instructor_rows | teaches_rows | product_rows |
|---|---|---|
| 12 | 15 | 180 |

A join is a product followed by a selection: $r \bowtie s$ is (roughly) $\sigma_{\text{common attrs equal}}(r \times s)$, then projecting away the duplicate columns.

## ∪, ∩, −: Set operations
Courses offered in Fall 2009 **or / and / but not** Spring 2010: the examples are in [[Set Operations]]. Both inputs must have the **same number of attributes with compatible domains**.

## Composing operations
"Names of Physics instructors earning more than 90,000":
$\Pi_{name}(\sigma_{dept\_name = "Physics" \wedge salary > 90000}(instructor))$ → Einstein.

> [!tip] Where this continues
> Ch 6 adds rename (ρ), assignment, outer joins, aggregation (𝒢) and division, plus the two relational calculi.

## Quiz
> [!question]- What's the difference between σ and Π?
> σ (selection) picks **rows** that satisfy a predicate; Π (projection) picks **columns** and removes duplicates.

> [!question]- How many tuples does instructor × teaches have, and why?
> 12 × 15 = 180. Every instructor tuple is paired with every teaches tuple.

> [!question]- Write the relational-algebra expression for "IDs of instructors who teach a course".
> $\Pi_{ID}(teaches)$, or equivalently $\Pi_{ID}(instructor \bowtie teaches)$.

## Related
- [[Relational Query Languages]] · [[SELECT FROM WHERE]] · [[Natural Join]] · [[Queries on Multiple Relations]] · [[Set Operations]]
