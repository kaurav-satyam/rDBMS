---
book: "6e §4.4.7"
chapter: 4
tags: [sql/constraint, pg-differs]
aliases: [assertion, create assertion, complex check conditions]
status: new
last_revised:
---
# Assertions (and Complex CHECK Conditions)

> [!tldr]
> `create assertion <name> check <predicate>;` states a condition the **whole database** must always satisfy, and can involve **many tables**.
> SQL has no "for all", so assertions usually use `not exists (… violation …)`.
> ⚠️ Expensive to check. **PostgreSQL (and most systems) don't support them.** Use triggers instead.

## Book examples (written as assertions)
*Every student's `tot_cred` equals the credits of the courses they've passed:*
```sql
create assertion credits_earned_constraint check
  (not exists (select ID
               from student
               where tot_cred <> (select coalesce(sum(credits), 0)
                                  from takes natural join course
                                  where student.ID = takes.ID
                                    and grade is not null and grade <> 'F')));
```
*An instructor can't teach in two different classrooms in the same semester and time slot.* (The same pattern: `not exists` a violating pair.)

## In PostgreSQL
```sql
create assertion positive_budget check
    (not exists (select * from department where budget <= 0));
```

> [!failure] PostgreSQL error
> ```text
> ERROR: CREATE ASSERTION is not yet implemented
> ```

> [!info] Book vs PostgreSQL: what to use instead
> | Need | PostgreSQL |
> |---|---|
> | condition on one row | `check` ([[CHECK Constraint]]) |
> | value must exist in another table's key | `foreign key` |
> | condition spanning tables | **trigger** (Ch 5), or a periodic check query |
>
> Notice the lab data would **violate** the first assertion: `tot_cred` in the sample data doesn't match `takes` (see [[UPDATE]]).

## Quiz
> [!question]- How do you write "for every X, condition C holds" in an assertion?
> `not exists (select … where X violates C)`: there's no X for which C fails.

> [!question]- Why do few systems implement assertions?
> They can involve any tables, so the system would have to re-check them after almost every change, which is very costly.

## Related
- [[CHECK Constraint]] · [[Integrity Constraints]] · [[DDL - Data Definition Language]]
