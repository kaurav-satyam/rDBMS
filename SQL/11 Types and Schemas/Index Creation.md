---
book: "6e §4.5.3"
chapter: 4
tags: [sql/ddl]
aliases: [index, create index, indices, drop index]
status: new
last_revised:
---
# Index Creation

> [!tldr]
> ```sql
> create index <name> on <relation> (<attribute list>);
> ```
> An **index** lets the DBMS find rows with given attribute values **without scanning the whole table**. It doesn't change query results, only speed (physical level).
> `create index` is **not in the SQL standard**, but almost every system supports it with this syntax.

## Book example
```sql
create index studentID_index on student (ID);
```
(Not needed in practice: a primary key already gets an index automatically.)

## See the indexes in PostgreSQL
```sql
begin;
create index student_dept_idx on student (dept_name);
select indexname, indexdef
from pg_indexes
where tablename = 'student'
order by indexname;
rollback;
```

**Result** · 2 rows

| indexname | indexdef |
|---|---|
| student_dept_idx | CREATE INDEX student_dept_idx ON public.student USING btree (dept_name) |
| student_pkey | CREATE UNIQUE INDEX student_pkey ON public.student USING btree (id) |

`student_pkey` was created automatically by `primary key (ID)`; `student_dept_idx` is ours. Both are **B-tree** indexes, PostgreSQL's default (Ch 11).

## When indexes help
| ✅ Helps | ❌ Costs |
|---|---|
| `where dept_name = 'Physics'` on big tables | every insert, update and delete must also update the index |
| joins on the indexed column | disk space |
| `order by` the indexed column | little benefit on tiny tables (the lab's tables are tiny) |

Use `EXPLAIN` to see whether a query uses an index ([[Query Processor]]).

## Quiz
> [!question]- Does creating an index change the result of any query?
> No, only how fast it runs (physical data independence).

> [!question]- Why don't you need `create index … on student (ID)` in practice?
> The primary key on `ID` already creates a unique index.

## Related
- [[Data Abstraction and Data Independence]] · [[Query Processor]] · [[Storage Manager]] · [[UNIQUE Constraint]]
