---
book: "6e §4.1.1, §4.1.3"
chapter: 4
tags: [sql/join]
aliases: [on, using, join on, join using, join condition]
status: new
last_revised:
---
# Join Conditions: ON and USING

> [!tldr]
> - `r join s on P`: pair rows where predicate **P** is true. **Any** condition, and columns may have different names. All columns of both relations are kept, so a common attribute like `ID` appears **twice**.
> - `r join s using (A1, …)`: match on the listed **same-named** columns, which appear **once**. Like `natural`, but you choose the columns.
> - For **inner** joins, `on P` ≡ putting P in `where`. For **outer** joins they are **not** the same ([[ON vs WHERE in outer joins]]).

## ON: book example
```sql
select *
from student join takes on student.ID = takes.ID
where student.ID = '00128';
```

**Result** · 2 rows

| id | name | dept_name | tot_cred | id | course_id | sec_id | semester | year | grade |
|---|---|---|---|---|---|---|---|---|---|
| 00128 | Zhang | Comp. Sci. | 102 | 00128 | CS-101 | 1 | Fall | 2009 | A |
| 00128 | Zhang | Comp. Sci. | 102 | 00128 | CS-347 | 1 | Fall | 2009 | A- |

`ID` appears twice (once from `student`, once from `takes`).

## USING
```sql
select *
from student join takes using (ID)
where ID = '00128';
```

**Result** · 2 rows

| id | name | dept_name | tot_cred | course_id | sec_id | semester | year | grade |
|---|---|---|---|---|---|---|---|---|
| 00128 | Zhang | Comp. Sci. | 102 | CS-101 | 1 | Fall | 2009 | A |
| 00128 | Zhang | Comp. Sci. | 102 | CS-347 | 1 | Fall | 2009 | A- |

`ID` appears once.

## ON ≡ WHERE for inner joins
```sql
select * from student join takes on student.ID = takes.ID;
-- same result as
select * from student, takes where student.ID = takes.ID;
```
The book says `on` is still worth using: the join condition sits next to the join, and the `where` clause holds only the other filters. That's easier to read, and it **matters for outer joins**.

## When to use which
| Use | When |
|---|---|
| `on` | different column names (`advisor.i_ID = instructor.ID`), non-equality conditions, or outer joins with extra conditions on the inner side |
| `using` | same-named key columns; you want each once |
| `natural` | rarely: only when you're sure *all* common names should match ([[Natural Join]]) |

## Quiz
> [!question]- In `student join takes on student.ID = takes.ID`, how many `ID` columns are in `select *`?
> Two. With `using (ID)` or `natural`, one.

> [!question]- When must you use `on` rather than `using`?
> When the columns have different names (e.g. `advisor.s_ID = student.ID`) or the condition isn't a simple equality.

## Related
- [[Joins]] · [[Outer Joins]] · [[Natural Join]] · [[ON vs WHERE in outer joins]]
