---
book: "6e §4.4.4"
chapter: 4
tags: [sql/constraint, pg-differs]
aliases: [check, check clause, check constraint]
status: new
last_revised:
---
# CHECK Constraint

> [!tldr]
> `check (P)`: every row must satisfy predicate P.
> ⚠️ A check is violated **only if P is FALSE**. If P is **UNKNOWN** (because of NULL), the row is **accepted**.
> The standard allows subqueries in P; **PostgreSQL (and most systems) don't**.

## Book examples (in the lab schema)
```sql
semester  varchar(6) check (semester in ('Fall', 'Winter', 'Spring', 'Summer')),
budget    numeric(12,2) check (budget > 0),
salary    numeric(8,2)  check (salary > 29000)
```
Effectively an **enumerated type** for `semester`.

```sql
insert into section values ('CS-101', '2', 'Autumn', 2010, 'Packard', '101', 'H');
```

> [!failure] PostgreSQL error
> ```text
> ERROR: new row for relation "section" violates check constraint "section_semester_check"
> DETAIL: Failing row contains (CS-101, 2, Autumn, 2010, Packard, 101, H).
> ```

## NULL passes the check
```sql
begin;
-- check (salary > 29000) evaluates to UNKNOWN for NULL -> row is accepted
insert into instructor values ('99002', 'Hopper', 'Comp. Sci.', null);
select * from instructor where ID = '99002';
rollback;
```

**Result** · 1 row

| id | name | dept_name | salary |
|---|---|---|---|
| 99002 | Hopper | Comp. Sci. | null |

`null > 29000` is UNKNOWN, which isn't FALSE, so the row is accepted. Add `not null` if NULL shouldn't be allowed.

## Adding a named check later
```sql
begin;
alter table course
    add constraint credits_range check (credits between 1 and 6);
insert into course values ('CS-500', 'Thesis', 'Comp. Sci.', 12);
rollback;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: new row for relation "course" violates check constraint "credits_range"
> DETAIL: Failing row contains (CS-500, Thesis, Comp. Sci., 12).
> ```

## Subqueries in CHECK
The book's example: every `section.time_slot_id` must exist in `time_slot`, written as `check (time_slot_id in (select time_slot_id from time_slot))`. PostgreSQL:

```sql
begin;
alter table section
    add check (time_slot_id in (select time_slot_id from time_slot));
rollback;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: cannot use subquery in check constraint
> ```

Such a check would have to be re-tested whenever **`time_slot`** changes too, not just `section`. That's why systems refuse it. Alternatives: a foreign key (if the target is a key), a trigger, or a schema redesign.

## Quiz
> [!question]- `check (salary > 29000)`: can a row with salary NULL be inserted?
> Yes. The check is UNKNOWN, and only FALSE is a violation.

> [!question]- Why don't most systems support subqueries in CHECK?
> The check would depend on other tables and need re-checking whenever *they* change, which is expensive. Use triggers or assertions instead.

## Related
- [[CHECK passes when the condition is UNKNOWN]] · [[Assertions]] · [[Integrity Constraints]] · [[User-Defined Types and Domains]]
