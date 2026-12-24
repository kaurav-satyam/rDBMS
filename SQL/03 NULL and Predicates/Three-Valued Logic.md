---
book: "6e §3.6"
chapter: 3
tags: [sql/null]
aliases: [3VL, unknown, three valued logic, truth table, is unknown]
status: new
last_revised:
---
# Three-Valued Logic (TRUE / FALSE / UNKNOWN)

> [!tldr]
> Any comparison involving NULL is **UNKNOWN**. Boolean operators then follow these rules:
> - **AND**: FALSE wins (`false and unknown = false`); otherwise UNKNOWN beats TRUE.
> - **OR**: TRUE wins (`true or unknown = true`); otherwise UNKNOWN beats FALSE.
> - **NOT**: `not unknown = unknown`.
> - `WHERE` keeps a row only if the result is **TRUE**.

## Truth tables
**AND**

| AND | TRUE | FALSE | UNKNOWN |
|---|---|---|---|
| **TRUE** | TRUE | FALSE | UNKNOWN |
| **FALSE** | FALSE | FALSE | FALSE |
| **UNKNOWN** | UNKNOWN | FALSE | UNKNOWN |

**OR**

| OR | TRUE | FALSE | UNKNOWN |
|---|---|---|---|
| **TRUE** | TRUE | TRUE | TRUE |
| **FALSE** | TRUE | FALSE | UNKNOWN |
| **UNKNOWN** | TRUE | UNKNOWN | UNKNOWN |

**NOT**: `not true = false`, `not false = true`, `not unknown = unknown`.

> [!tip] Intuition
> Think of UNKNOWN as "could be either". `false and ?` is false whatever `?` is; `true or ?` is true whatever `?` is. In every other case the answer depends on `?`, so it stays UNKNOWN.

## Verified in PostgreSQL
Every combination (t = TRUE, f = FALSE):

```sql
select a, b,
       a and b as "a AND b",
       a or b  as "a OR b",
       not a   as "NOT a"
from (values (true), (false), (null::boolean)) as x(a)
cross join (values (true), (false), (null::boolean)) as y(b);
```

**Result** · 9 rows

| a | b | a AND b | a OR b | NOT a |
|---|---|---|---|---|
| t | t | t | t | f |
| t | f | f | t | f |
| t | UNKNOWN | UNKNOWN | t | f |
| f | t | f | t | t |
| f | f | f | f | t |
| f | UNKNOWN | f | UNKNOWN | t |
| UNKNOWN | t | UNKNOWN | t | UNKNOWN |
| UNKNOWN | f | f | UNKNOWN | UNKNOWN |
| UNKNOWN | UNKNOWN | UNKNOWN | UNKNOWN | UNKNOWN |

## Testing for UNKNOWN
`is unknown` / `is not unknown` test a boolean result (`is null` does the same for booleans in PostgreSQL):

```sql
select (null > 5) is unknown as null_gt_5_is_unknown,
       (5 > 3) is unknown    as five_gt_3_is_unknown,
       (null > 5) is not true as not_true;
```

**Result** · 1 row

| null_gt_5_is_unknown | five_gt_3_is_unknown | not_true |
|---|---|---|
| t | f | t |

## Where UNKNOWN matters
| Context | UNKNOWN treated as | Consequence |
|---|---|---|
| `WHERE`, `ON`, `HAVING` | not TRUE → **row dropped** | NULL rows silently disappear ([[NULL Values]]) |
| `CHECK` constraint | not FALSE → **row accepted** | NULLs pass checks ([[CHECK passes when the condition is UNKNOWN]]) |
| `NOT IN (… null …)` | UNKNOWN for every non-member | returns nothing ([[NOT IN with a NULL returns nothing]]) |

## Quiz
> [!question]- What are `false and unknown`, `true or unknown`, and `not unknown`?
> FALSE, TRUE, UNKNOWN.

> [!question]- `where salary > 50000 or dept_name = 'Physics'` with salary NULL and dept 'Physics': kept?
> Yes. `unknown or true` = TRUE.

> [!question]- Same row, but `and` instead of `or`?
> `unknown and true` = UNKNOWN, so the row is **not** returned.

## Related
- [[NULL Values]] · [[Predicates]] · [[NULL Cheatsheet]]
