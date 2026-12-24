---
book: "6e §4.3"
chapter: 4
tags: [rule, sql/transaction, pg-differs]
aliases: [current transaction is aborted, commands ignored until end of transaction block]
status: new
last_revised:
---
# An error aborts the whole transaction (PostgreSQL)

> [!important] Rule
> In PostgreSQL, after **any** error inside `begin … `, every following statement is rejected with *"current transaction is aborted"* until you **`rollback`** (or roll back to a savepoint). Even `commit` then just rolls back.

## Demo
```sql
begin;
insert into department values ('Astronomy', 'Watson', -5);   -- violates check (budget > 0)
select count(*) from department;                               -- refused: transaction is aborted
rollback;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: new row for relation "department" violates check constraint "department_budget_check"
> DETAIL: Failing row contains (Astronomy, Watson, -5.00).
> ERROR: current transaction is aborted, commands ignored until end of transaction block
> ```

## What to do
- `rollback;` and start again; or
- use **savepoints** to undo just part of the transaction:
  ```sql
  begin;
  savepoint before_insert;
  insert into department values ('Astronomy', 'Watson', -5);   -- fails
  rollback to savepoint before_insert;                         -- transaction usable again
  select count(*) from department;                             -- works
  commit;
  ```

> [!info] Other systems
> Some databases (e.g. SQL Server and MySQL by default) roll back just the failed statement and let the transaction continue. Don't assume one behaviour from another system.

## Related
- [[Transactions]] · [[Transaction Management Overview]]
