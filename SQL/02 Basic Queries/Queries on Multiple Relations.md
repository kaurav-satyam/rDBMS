---
book: "6e §3.3.2"
chapter: 3
tags: [sql/query, sql/join]
aliases: [multiple relations, cartesian product, cross join, comma join, join in where clause, ambiguous column]
status: new
last_revised:
---
# Queries on Multiple Relations

> [!tldr]
> Listing several relations in `from` forms their **Cartesian product** (every combination of rows). The **`where`** clause then keeps the combinations that make sense, usually where a foreign key equals a key.
> When an attribute name appears in more than one relation, **qualify it**: `instructor.ID`, `teaches.ID`.

## Book example: who teaches which course
```sql
select name, course_id
from instructor, teaches
where instructor.ID = teaches.ID;
```

**Result** · 15 rows

| name | course_id |
|---|---|
| Srinivasan | CS-101 |
| Srinivasan | CS-315 |
| Srinivasan | CS-347 |
| Wu | FIN-201 |
| Mozart | MU-199 |
| Einstein | PHY-101 |
| El Said | HIS-351 |
| Katz | CS-101 |
| Katz | CS-319 |
| Crick | BIO-101 |
| Crick | BIO-301 |
| Brandt | CS-190 |
| Brandt | CS-190 |
| Brandt | CS-319 |
| Kim | EE-181 |

Gold, Califieri and Singh are missing: they teach no sections, so no `teaches` row matches them. To keep them, use an [[Outer Joins|outer join]].

## Adding more conditions
Only instructors in Comp. Sci.:

```sql
select name, course_id
from instructor, teaches
where instructor.ID = teaches.ID
  and instructor.dept_name = 'Comp. Sci.';
```

**Result** · 8 rows

| name | course_id |
|---|---|
| Srinivasan | CS-101 |
| Srinivasan | CS-315 |
| Srinivasan | CS-347 |
| Katz | CS-101 |
| Katz | CS-319 |
| Brandt | CS-190 |
| Brandt | CS-190 |
| Brandt | CS-319 |

## Without the join condition you get the full product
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

> [!warning] Forgetting the join condition
> `from instructor, teaches` with **no** `instructor.ID = teaches.ID` gives 180 meaningless pairs. With big tables the result explodes: 10,000 × 10,000 = 100 million rows.

## Ambiguous attribute names
```sql
select ID, name, course_id
from instructor, teaches
where instructor.ID = teaches.ID;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: column reference "id" is ambiguous
> ```

Fix: `select instructor.ID, name, course_id …`. Unique names like `name` and `course_id` don't need a prefix.

## Same thing in `JOIN` syntax
```sql
select name, course_id
from instructor join teaches on instructor.ID = teaches.ID;   -- §4.1, see Join Conditions
```
`from a cross join b` is the explicit way to write a Cartesian product.

## Quiz
> [!question]- What does `from instructor, teaches` (no `where`) produce?
> The Cartesian product: every instructor paired with every teaches row (12 × 15 = 180 rows).

> [!question]- Why does `select ID from instructor, teaches where instructor.ID = teaches.ID` fail?
> `ID` is ambiguous: it exists in both relations. Qualify it as `instructor.ID` or `teaches.ID`.

> [!question]- Why don't Gold, Califieri and Singh appear in "who teaches which course"?
> They have no matching `teaches` rows, and an inner join keeps only matching pairs.

## Related
- [[SELECT FROM WHERE]] · [[Natural Join]] · [[Join Conditions - ON and USING]] · [[Rename with AS]] · [[Relational Operations]]
