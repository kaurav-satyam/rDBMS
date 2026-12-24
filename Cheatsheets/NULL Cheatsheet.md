---
book: "6e §2.1, §3.6, §3.7.4, §3.8, §4.4"
chapter: 3
tags: [cheatsheet, sql/null]
aliases: [null rules, null behaviour, null summary]
status: new
last_revised:
---
# NULL Cheatsheet

> [!tldr] One table for every NULL question
> Each row links to the note with the verified example.

| Situation | Behaviour | Example | Note |
|---|---|---|---|
| Arithmetic | NULL | `5 + null` → NULL | [[NULL Values]] |
| Comparison `= <> < >` | UNKNOWN | `null = null` → UNKNOWN | [[NULL Values]] |
| `AND` / `OR` / `NOT` | three-valued logic | `false and unknown` → FALSE, `true or unknown` → TRUE | [[Three-Valued Logic]] |
| `WHERE` / `HAVING` / `ON` | keeps only TRUE | NULL rows silently dropped | [[Never compare with = NULL]] |
| Test for NULL | `IS NULL`, `IS NOT NULL` | `grade is null` | [[NULL Values]] |
| Test a boolean for UNKNOWN | `IS UNKNOWN` | `(salary > 1) is unknown` | [[Three-Valued Logic]] |
| `DISTINCT`, `GROUP BY` | NULLs treated as **equal**: one group | `group by grade` → one NULL group | [[GROUP BY]] |
| `UNION` / `INTERSECT` / `EXCEPT` | NULLs treated as equal (duplicates) | | [[Set Operations]] |
| `count(*)` | counts rows with NULLs | 22 | [[COUNT - rows vs values vs distinct values]] |
| `count(col)`, `sum`, `avg`, `min`, `max` | **ignore** NULLs | `avg(10, null, 20)` = 15 | [[Aggregates ignore NULL]] |
| Aggregate of empty/all-NULL input | `count` → 0, others → NULL | `sum` of nothing = NULL | [[Aggregation with NULL and Boolean Values]] |
| `IN (… null …)` | TRUE if found, else UNKNOWN | | [[IN and NOT IN]] |
| `NOT IN (… null …)` | never TRUE → **empty result** | | [[NOT IN with a NULL returns nothing]] |
| `EXISTS` / `NOT EXISTS` | unaffected by NULLs in the rows | | [[EXISTS and NOT EXISTS]] |
| `ORDER BY` (PostgreSQL) | NULLs **last** in `asc`, **first** in `desc` | `nulls first/last` to override | [[ORDER BY]] |
| Outer join padding | missing side filled with NULL | Snow's `course_id` | [[Outer Joins]] |
| `CHECK (P)` | UNKNOWN **passes** | NULL salary accepted | [[CHECK passes when the condition is UNKNOWN]] |
| `UNIQUE` constraint | many NULLs allowed | two NULL phones OK | [[UNIQUE Constraint]] |
| `PRIMARY KEY` | NULL not allowed | | [[Keys]] |
| Foreign key column = NULL | constraint satisfied | | [[FOREIGN KEY Constraint]] |
| Scalar subquery with 0 rows | NULL | Gold's fall course | [[Scalar Subqueries]] |
| `CASE` with no match and no `ELSE` | NULL | | [[CASE Expression]] |
| Replace NULL | `coalesce(x, default)` | `coalesce(grade, 'not graded')` | [[NULL Values]] |

## Related
- [[Domain and Atomicity]] (what NULL means) · [[Predicates]]
