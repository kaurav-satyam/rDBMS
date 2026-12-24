---
book: "6e §2.3"
chapter: 2
tags: [concept/relational-model, pg-differs]
aliases: [foreign key, referential integrity, referencing relation, referenced relation, referential integrity constraint]
status: new
last_revised:
---
# Foreign Keys and Referential Integrity

> [!tldr]
> - A **foreign key**: attribute(s) of relation **r1** (the *referencing* relation) whose values must match the **primary key** of relation **r2** (the *referenced* relation).
>   Example: `instructor.dept_name` → `department.dept_name`.
> - A **referential integrity constraint** is the *general* rule "values in r1's attributes must appear in r2's attributes".
> - **Every foreign key is a referential integrity constraint, but not every referential integrity constraint is a foreign key.** The textbook example is `section.time_slot_id`.

## Foreign keys in the University schema
| Referencing (r1) | Attribute(s) | Referenced (r2) |
|---|---|---|
| course, instructor, student | `dept_name` | department |
| section | `course_id` | course |
| section | `(building, room_number)` | classroom |
| teaches, takes | `(course_id, sec_id, semester, year)` | section |
| teaches | `ID` | instructor |
| takes | `ID` | student |
| advisor | `s_ID` / `i_ID` | student / instructor |
| prereq | `course_id` and `prereq_id` | course (twice) |

## What the constraint does
Insert an instructor in a department that doesn't exist:

```sql
insert into instructor values ('99999', 'Nobody', 'Astronomy', 50000);
```

> [!failure] PostgreSQL error
> ```text
> ERROR: insert or update on table "instructor" violates foreign key constraint "instructor_dept_name_fkey"
> DETAIL: Key (dept_name)=(Astronomy) is not present in table "department".
> ```

## The `time_slot_id` case
Every `section.time_slot_id` should appear in `time_slot`. But `time_slot`'s primary key is `(time_slot_id, day, start_hr, start_min)`: one row **per meeting**, so slot `'A'` appears three times (M, W, F).

That makes it a referential integrity constraint, **not** a foreign key: `time_slot_id` alone isn't a key of `time_slot`. PostgreSQL refuses to declare it:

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

The data still *satisfies* the rule (it just isn't enforced):

```sql
-- every time_slot_id used by section exists in time_slot? (count the ones that don't)
select count(*) as section_rows_with_unknown_slot
from section
where time_slot_id not in (select time_slot_id from time_slot);
```

**Result** · 1 row

| section_rows_with_unknown_slot |
|---|
| 0 |

> [!info] Book vs PostgreSQL
> - **Book (SQL standard)**: an FK must reference a primary key or a candidate key declared `unique`.
> - **PostgreSQL**: the same; it needs a `PRIMARY KEY` or `UNIQUE` constraint on exactly the referenced columns.
> - To enforce rules like `time_slot_id`, the book mentions `check` with subqueries or assertions ([[Assertions]]). PostgreSQL supports neither, so you'd use a **trigger** (Ch 5) or redesign the schema.

## Quiz
> [!question]- In "`instructor.dept_name` references `department`", which is the referencing and which the referenced relation?
> `instructor` is the **referencing** relation; `department` is the **referenced** relation.

> [!question]- Why isn't `section.time_slot_id` a foreign key?
> `time_slot_id` alone isn't a key of `time_slot`, which has one row per day and start time. An FK must reference a key.

> [!question]- Which relation has two foreign keys to the *same* relation?
> `prereq`: both `course_id` and `prereq_id` reference `course`.

## Related
- [[Keys]] · [[FOREIGN KEY Constraint]] (SQL syntax, cascades) · [[A foreign key must reference a key]] · [[Schema Diagrams]]
