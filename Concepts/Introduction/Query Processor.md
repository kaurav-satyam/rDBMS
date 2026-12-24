---
book: "6e §1.7.2"
chapter: 1
tags: [concept/intro]
aliases: [query processor, DDL interpreter, DML compiler, query optimization, query evaluation engine, evaluation plan, EXPLAIN]
status: new
last_revised:
---
# Query Processor

> [!tldr]
> The **query processor** turns your declarative SQL into low-level steps. It has **3 components**:
> **DDL interpreter**, **DML compiler** (which includes **query optimization**), and the **query evaluation engine**.

## Components
| Component | Job |
|---|---|
| **DDL interpreter** | Interprets DDL statements and records the definitions in the [[Data Dictionary]] |
| **DML compiler** | Translates a DML query into an **evaluation plan** of low-level instructions. A query has many equivalent plans; **query optimization** picks the lowest-cost one |
| **Query evaluation engine** | Executes the low-level instructions of the chosen plan |

```mermaid
flowchart LR
    Q["SQL query"] --> C["DML compiler<br/>parse + optimize"] --> P["evaluation plan"] --> E["query evaluation engine"] --> R["result"]
    C -. reads .-> D[("data dictionary")]
```

## See the chosen plan in PostgreSQL: `EXPLAIN`
```sql
explain
select name
from instructor
where dept_name = 'Physics';
```

**Result** · 2 rows

| QUERY PLAN |
|---|
| Seq Scan on instructor  (cost=0.00..15.50 rows=2 width=58) |
|   Filter: ((dept_name)::text = 'Physics'::text) |

The optimizer chose a **sequential scan** (read every row and filter), because `instructor` is tiny and `dept_name` has no index. With millions of rows and an index on `dept_name`, it would choose an index scan. You don't change the query, only the physical design ([[Data Abstraction and Data Independence]]).

> [!tip] Where this continues
> Query processing is Ch 12 and query optimization is Ch 13. For now: **SQL says what; the optimizer decides how.**

## Quiz
> [!question]- What is an evaluation plan, and who chooses it?
> The sequence of low-level operations that computes a query's result. The DML compiler's **query optimizer** chooses the cheapest of the equivalent plans.

> [!question]- Which PostgreSQL command shows the plan chosen for a query?
> `EXPLAIN <query>`. `EXPLAIN ANALYZE` also runs the query and reports actual times.

## Related
- [[Storage Manager]] · [[DML - Data Manipulation Language]] · [[Index Creation]]
