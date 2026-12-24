---
book: "6e §3.2.2, §3.9.1"
chapter: 3
tags: [rule, sql/ddl, sql/dml, pg-differs]
aliases: [drop vs delete, truncate, delete all rows]
status: new
last_revised:
---
# DROP TABLE vs DELETE FROM vs TRUNCATE

> [!important] Rule
> | Statement | Rows | Table (schema) | Can filter with WHERE | Kind |
> |---|---|---|---|---|
> | `delete from r [where P]` | removed (all or some) | **kept** | ✅ | DML |
> | `truncate r` | **all** removed, fast | **kept** | ❌ | DDL-like (not in the book) |
> | `drop table r` | gone | **gone** | ❌ | DDL |

## Demo
```sql
begin;
create table scratch (x int);
insert into scratch values (1), (2), (3);
delete from scratch;                       -- rows gone, table stays
select count(*) as rows_after_delete from scratch;
drop table scratch;                        -- table itself gone
select count(*) from scratch;
rollback;
```

**Result** · 1 row

| rows_after_delete |
|---|
| 0 |

> [!failure] PostgreSQL error
> ```text
> ERROR: relation "scratch" does not exist
> ```

## Notes
- `delete` fires per-row actions: foreign-key cascades and triggers. It's slow on huge tables.
- `truncate` (SQL:2008; PostgreSQL) empties a table quickly. In PostgreSQL it fails if other tables reference it, unless you add `cascade`, and it **is** transactional (can be rolled back).
- After `drop table r`, every query on `r` fails, and views using it must be dropped too (`drop table r cascade`).

## Related
- [[DELETE]] · [[ALTER TABLE and DROP TABLE]]
