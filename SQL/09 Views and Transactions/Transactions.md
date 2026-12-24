---
book: "6e §4.3"
chapter: 4
tags: [sql/transaction, pg-differs]
aliases: [transaction, commit, commit work, rollback, rollback work, begin, autocommit, atomic]
status: new
last_revised:
---
# Transactions

> [!tldr]
> A **transaction** is a sequence of queries and updates that forms **one unit**. It ends with:
> - **`commit work`**: make the changes permanent (durable);
> - **`rollback work`**: undo **all** of the transaction's changes, back to the state before it started.
>
> It's atomic: **all or nothing**. The word `work` is optional. By default, most systems (PostgreSQL included) run each statement as its own transaction (**autocommit**), unless you start a block with `begin`.

## Funds transfer, then rollback
```sql
begin;
update department set budget = budget - 10000 where dept_name = 'Physics';
update department set budget = budget + 10000 where dept_name = 'Music';
select dept_name, budget from department
where dept_name in ('Music', 'Physics') order by dept_name;   -- inside the transaction
rollback;
select dept_name, budget from department
where dept_name in ('Music', 'Physics') order by dept_name;   -- after ROLLBACK
```

**Result** · 2 rows

| dept_name | budget |
|---|---|
| Music | 90000.00 |
| Physics | 60000.00 |

**Result** · 2 rows

| dept_name | budget |
|---|---|
| Music | 80000.00 |
| Physics | 70000.00 |

Inside the transaction, Physics lost 10,000 and Music gained 10,000. After `rollback`, both are back to the original values. Every data-changing example in this vault uses this `begin … rollback` pattern.

## Syntax
```sql
begin;                -- PostgreSQL / standard: start transaction
  update …;
  update …;
commit;               -- or: rollback;
```
Standard SQL:1999 also has `begin atomic … end` for a block of statements.

## PostgreSQL gotcha: an error aborts the whole block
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

After any error, PostgreSQL ignores **every** following statement until you `rollback`. Some other systems just skip the failed statement and carry on. See [[An error aborts the whole transaction (PostgreSQL)]].

> [!info] Book vs PostgreSQL
> | Book / standard | PostgreSQL |
> |---|---|
> | `commit work` / `rollback work` | `commit` / `rollback` (`work` and `transaction` optional) |
> | a transaction starts implicitly with the first statement | autocommit is **on**; use `begin` / `start transaction` |
> | `begin atomic … end` | used in function bodies; in plain SQL, use `begin; … commit;` |
>
> In **DBeaver**, check the toolbar's auto-commit toggle: in manual mode you must `commit` yourself, or your changes are lost.

## Quiz
> [!question]- What does `rollback` undo?
> **All** changes made by the current transaction since it began.

> [!question]- Which ACID properties does commit/rollback give you directly?
> **Atomicity** (all or nothing) and **durability** (committed changes persist). See [[Transaction Management Overview]].

> [!question]- In PostgreSQL, after an error inside `begin; …`, can you keep running statements?
> No. They're rejected ("current transaction is aborted") until you `rollback` (or roll back to a savepoint).

## Related
- [[Transaction Management Overview]] · [[Deferred Constraint Checking]] · [[An error aborts the whole transaction (PostgreSQL)]]
