---
book: "6e §3.3.1, §3.4.3"
chapter: 3
tags: [sql/query]
aliases: [select, from, where, select distinct, distinct, select all, basic query structure, select star]
status: new
last_revised:
---
# SELECT … FROM … WHERE

> [!tldr]
> ```sql
> select [distinct | all] A1, A2, ..., An    -- which columns (≈ projection Π)
> from   r1, r2, ..., rm                     -- which relations (≈ Cartesian product ×)
> where  P;                                  -- which rows (≈ selection σ)
> ```
> - SQL keeps **duplicates** by default (`all`). Use **`distinct`** to remove them.
> - `select *` = all attributes. `select instructor.*` = all attributes of one relation.
> - `select` can compute expressions (`salary * 1.1`); `where` can combine conditions with `and`, `or`, `not`.

## Single relation
```sql
select name from instructor;
```

**Result** · 12 rows

| name |
|---|
| Srinivasan |
| Wu |
| Mozart |
| Einstein |
| El Said |
| Gold |
| Katz |
| Califieri |
| Singh |
| Crick |
| Brandt |
| Kim |

## Duplicates: `all` (default) vs `distinct`
```sql
select dept_name from instructor order by dept_name;
```

**Result** · 12 rows

| dept_name |
|---|
| Biology |
| Comp. Sci. |
| Comp. Sci. |
| Comp. Sci. |
| Elec. Eng. |
| Finance |
| Finance |
| History |
| History |
| Music |
| Physics |
| Physics |

With `distinct`, each value appears once, which is relational-algebra Π:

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

`select all dept_name …` means the same as the default (keep duplicates). Nobody writes it, but you should recognise it.

## Expressions in `select`
`+ − * /` on constants and attributes. The result doesn't change the table, only what you see:

```sql
select ID, name, salary * 1.1 as salary_plus_10pct
from instructor
where dept_name = 'Physics';
```

**Result** · 2 rows

| id | name | salary_plus_10pct |
|---|---|---|
| 22222 | Einstein | 104500.000 |
| 33456 | Gold | 95700.000 |

## Conditions in `where`
Comparison operators `< <= > >= = <>`, combined with `and`, `or`, `not`:

```sql
select name
from instructor
where dept_name = 'Comp. Sci.' and salary > 70000;
```

**Result** · 2 rows

| name |
|---|
| Katz |
| Brandt |

## `select relation.*` (§3.4.3)
```sql
select instructor.*, teaches.course_id
from instructor, teaches
where instructor.ID = teaches.ID
  and instructor.dept_name = 'Physics';
```

**Result** · 1 row

| id | name | dept_name | salary | course_id |
|---|---|---|---|---|
| 22222 | Einstein | Physics | 95000.00 | PHY-101 |

## How to read any query (the book's rule)
1. Form the **Cartesian product** of the relations in `from`.
2. Apply the **`where`** predicate to each resulting tuple.
3. For each surviving tuple, output the **`select`** attributes (removing duplicates if `distinct`).

That's the *meaning*, not how the DBMS runs it; the optimizer finds a faster plan ([[Query Processor]]). Full order including `group by`, `having`, `order by`: [[SQL Logical Query Order]].

## Quiz
> [!question]- How many rows does `select dept_name from instructor` return, and how many with `distinct`?
> 12 (one per instructor, with duplicates) vs 7 (one per department).

> [!question]- Which relational-algebra operation does each clause correspond to?
> `select` ≈ Π (projection), `from` ≈ × (Cartesian product), `where` ≈ σ (selection).

> [!question]- Does `select salary * 1.1 from instructor` change any salaries?
> No. It only computes values for the result. Use [[UPDATE]] to change data.

## Related
- [[Queries on Multiple Relations]] · [[Rename with AS]] · [[ORDER BY]] · [[Predicates]] · [[SELECT aliases are not visible in WHERE]]
