---
book: "6e §3.3.3, §4.1"
chapter: 4
tags: [sql/join, hub]
aliases: [join, join types, join conditions, inner join, join expressions]
status: new
last_revised:
---
# Joins (hub)

> [!tldr]
> A join = **join type** + **join condition** (book §4.1.3):
>
> | Join types | Join conditions |
> |---|---|
> | `inner join` (plain `join` means inner) | `natural`: all same-named attributes |
> | `left outer join` | `on <predicate>`: any condition |
> | `right outer join` | `using (A1, A2, …)`: the listed same-named attributes |
> | `full outer join` | |
>
> Any type can be combined with any condition: `natural left outer join`, `full outer join … using (ID)`, etc.
> **Inner** joins keep only matching pairs; **outer** joins also keep unmatched rows, padded with NULLs.

## Pick the right join
```mermaid
flowchart TD
    A{Need rows that have<br/>NO match?} -- no --> I[inner join]
    A -- "yes, from the left table" --> L[left outer join]
    A -- "yes, from the right table" --> R[right outer join]
    A -- "yes, from both" --> F[full outer join]
    I --> C{How to match?}
    L --> C
    R --> C
    F --> C
    C -- "same-named columns, all of them" --> N["natural ⚠️"]
    C -- "same-named columns, chosen ones" --> U["using (cols)"]
    C -- "any condition / different names" --> O["on predicate"]
```

## Visual summary
The full side-by-side picture with tiny tables is in **[[Joins at a Glance]]**.

| Join | Rows returned |
|---|---|
| inner | matching pairs only |
| left outer | inner result + unmatched **left** rows (right side NULL) |
| right outer | inner result + unmatched **right** rows (left side NULL) |
| full outer | inner result + unmatched rows from **both** sides |
| cross (×) | every pair: no condition |

## Notes in this folder
- [[Join Conditions - ON and USING]]: `on`, `using`, and how they differ from `natural`
- [[Outer Joins]]: left, right, full, with the book's examples
- [[Natural Join]] (§3.3.3): the `natural` trap
- [[Queries on Multiple Relations]] (§3.3.2): joins written in `where`

## Quiz
> [!question]- What does plain `join` mean?
> `inner join`.

> [!question]- Name the 4 join types and 3 join conditions.
> Types: inner, left outer, right outer, full outer. Conditions: natural, on, using.

> [!question]- Which join finds students who have taken **no** course?
> `student left outer join takes …` and keep the rows where the `takes` side is NULL ([[Outer Joins]]).

## Related
- [[Joins at a Glance]] · [[ON vs WHERE in outer joins]] · [[NATURAL JOIN matches every same-named column]] · [[Relational Operations]]
