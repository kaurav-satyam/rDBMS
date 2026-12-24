---
book: "6e §3.4.2, §3.4.5, §3.6, §3.8"
chapter: 3
tags: [sql/predicate, hub]
aliases: [predicate, predicates at a glance, where conditions]
status: new
last_revised:
---
# Predicates (hub)

> [!tldr]
> A **predicate** is a condition that evaluates to **TRUE, FALSE, or UNKNOWN** ([[Three-Valued Logic]]).
> Predicates are used in `WHERE`, `HAVING`, `ON` and `CHECK`. `WHERE`/`HAVING`/`ON` keep a row **only if the predicate is TRUE**; `CHECK` rejects a row only if it is **FALSE**.

## All predicates at a glance
| Predicate | TRUE when… | Example (University DB) | Book | Detail |
|---|---|---|---|---|
| **Comparison** `= <> < <= > >=` | the comparison holds | `salary > 80000` | §3.3 | [[SELECT FROM WHERE]] |
| **BETWEEN** `a AND b` | `a ≤ x ≤ b` (inclusive) | `salary between 90000 and 100000` | §3.4.5 | [[BETWEEN and Row Comparison]] |
| **Row comparison** | each component compares | `(ID, dept_name) = (teaches.ID, 'Biology')` | §3.4.5 | [[BETWEEN and Row Comparison]] |
| **LIKE** | string matches pattern (`%`, `_`) | `building like '%Watson%'` | §3.4.2 | [[String Operations and LIKE]] |
| **IS [NOT] NULL** | value is (not) NULL; never UNKNOWN | `grade is null` | §3.6 | [[NULL Values]] |
| **IS [NOT] UNKNOWN** | a boolean result is (not) UNKNOWN | `(salary > 1000) is unknown` | §3.6 | [[Three-Valued Logic]] |
| **IN** (list or subquery) | value equals **some** member | `dept_name in ('Music', 'History')` | §3.8.1 | [[IN and NOT IN]] |
| **NOT IN** | value equals **no** member, *and the set has no NULLs* | `course_id not in (select …)` | §3.8.1 | [[NOT IN with a NULL returns nothing]] |
| **op SOME / ANY** | comparison holds for **at least one** value | `salary > some (select salary …)` | §3.8.2 | [[SOME, ANY and ALL]] |
| **op ALL** | comparison holds for **every** value (TRUE for an empty set) | `salary > all (select salary …)` | §3.8.2 | [[SOME, ANY and ALL]] |
| **EXISTS** | subquery returns **at least one row** | `exists (select * from teaches where …)` | §3.8.3 | [[EXISTS and NOT EXISTS]] |
| **UNIQUE** | subquery has **no duplicate rows** | *(not supported in PostgreSQL)* | §3.8.4 | [[UNIQUE Predicate]] |

> [!warning] Correction to the old version of this note
> It said ANY "compares a value to every value". That describes **ALL**.
> **ANY / SOME** is true if the comparison holds for **at least one** value; **ALL** is true only if it holds for **every** value.
> `= ANY` is the same as `IN`; `<> ALL` is the same as `NOT IN`.

## Combining predicates
`and`, `or`, `not`, with **three-valued logic** whenever NULL is involved. One NULL can make a whole condition UNKNOWN, and then the row is dropped silently. Truth tables are in [[Three-Valued Logic]]; all NULL behaviours are in [[NULL Cheatsheet]].

## Quiz
> [!question]- What three values can a predicate have?
> TRUE, FALSE, UNKNOWN.

> [!question]- `x = ANY (subquery)` is equivalent to which predicate? And `x <> ALL (subquery)`?
> `x IN (subquery)` and `x NOT IN (subquery)`.

> [!question]- A row's `WHERE` predicate evaluates to UNKNOWN. Is the row returned?
> No. `WHERE` keeps only TRUE rows.

## Related
- [[NULL Values]] · [[Three-Valued Logic]] · [[Nested Subqueries]] · [[CHECK passes when the condition is UNKNOWN]]
