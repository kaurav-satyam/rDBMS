---
book: "6e §3.3, §3.7.3"
chapter: 3
tags: [cheatsheet]
aliases: [query execution order, logical processing order, order of clauses]
status: new
last_revised:
---
# SQL Logical Query Order

> [!tldr] You **write** in one order, SQL **evaluates** in another
> | Written | Evaluated |
> |---|---|
> | 1. `SELECT` | 5 |
> | 2. `FROM` / `JOIN … ON` | **1** |
> | 3. `WHERE` | **2** |
> | 4. `GROUP BY` | **3** |
> | 5. `HAVING` | **4** |
> | 6. `ORDER BY` | **6** |
>
> `DISTINCT` is applied right after `SELECT`; `LIMIT`/`FETCH` last. Set operations (`UNION`…) combine complete query blocks before the final `ORDER BY`.

```mermaid
flowchart LR
    F["1 FROM / JOIN<br/>build rows"] --> W["2 WHERE<br/>filter rows"] --> G["3 GROUP BY<br/>make groups"] --> H["4 HAVING<br/>filter groups"] --> S["5 SELECT<br/>compute columns, aliases<br/>+ DISTINCT"] --> O["6 ORDER BY<br/>sort (+ LIMIT)"]
```

This is the *logical* meaning (book §3.3.2 and §3.7.3); the optimizer may run things differently as long as the result is the same.

## What this order explains
| Symptom | Because |
|---|---|
| `where avg(salary) > …` → error | aggregates don't exist yet at step 2 → [[WHERE filters rows, HAVING filters groups]] |
| `where new_salary > …` (a select alias) → error | aliases are created at step 5 → [[SELECT aliases are not visible in WHERE]] |
| `order by new_salary` works | step 6 comes after step 5 |
| `select dept_name, ID … group by dept_name` → error | after step 3 only grouped columns and aggregates have one value per group → [[Non-aggregated columns must be in GROUP BY]] |
| A `left join` filter in `WHERE` drops the NULL rows | step 2 runs after the join at step 1 → [[ON vs WHERE in outer joins]] |
| A department with no matching rows doesn't appear in the `group by` result | removed at step 2, so it never forms a group → [[GROUP BY]] |

## Quiz
> [!question]- In which order are `WHERE`, `GROUP BY`, `HAVING`, `SELECT` evaluated?
> `WHERE` → `GROUP BY` → `HAVING` → `SELECT`.

> [!question]- Can `HAVING` use a select-list alias in standard SQL?
> No. `HAVING` (step 4) runs before `SELECT` (step 5).

## Related
- [[SELECT FROM WHERE]] · [[HAVING]] · [[SQL Syntax Quick Reference]]
