---
book: "6e §2.3, §4.4.5"
chapter: 4
tags: [rule, sql/constraint]
aliases: [no unique constraint matching given keys, time_slot foreign key]
status: new
last_revised:
---
# A foreign key must reference a key

> [!important] Rule
> The columns a foreign key references must be the referenced table's **primary key** or a **`unique`** (candidate) key. Otherwise you can't declare the FK, even if the data happens to match.

## ❌ `section.time_slot_id → time_slot`
`time_slot`'s key is `(time_slot_id, day, start_hr, start_min)`, so `time_slot_id` alone repeats (A appears for M, W, F):

```sql
begin;
alter table section
    add foreign key (time_slot_id) references time_slot (time_slot_id);
rollback;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: there is no unique constraint matching given keys for referenced table "time_slot"
> ```

## What the book does instead
The schema keeps `time_slot_id` **without** a foreign key. The rule "every section's slot exists" is a **referential-integrity constraint that isn't a foreign key**. It's shown in [[Schema Diagrams]] without an arrow, and would need a check with a subquery ([[CHECK Constraint]]), an assertion, or a trigger to enforce.

> [!warning] Correction to the old version of the schema note
> It listed `Section.time_slot_id → Time_slot` as a foreign key. Fixed in [[University Schema]].

## Related
- [[Foreign Keys and Referential Integrity]] · [[FOREIGN KEY Constraint]] · [[Keys]]
