---
book: "6e §4.4.5"
chapter: 4
tags: [sql/constraint]
aliases: [foreign key, references, on delete cascade, on update cascade, set null, set default, referential actions, cascading]
status: new
last_revised:
---
# FOREIGN KEY Constraint (and Referential Actions)

> [!tldr]
> ```sql
> foreign key (A1, …) references s [(B1, …)]
>     [on delete  cascade | set null | set default | restrict | no action]
>     [on update  cascade | set null | set default | restrict | no action]
> ```
> - The referenced columns must be a **primary key** (the default) or **`unique`** in `s`.
> - **Default action:** reject the delete or update that would break the reference.
> - **NULL** in a foreign-key column is allowed and **automatically satisfies** the constraint.

## Inserting a dangling reference
```sql
insert into instructor values ('99999', 'Nobody', 'Astronomy', 50000);
```

> [!failure] PostgreSQL error
> ```text
> ERROR: insert or update on table "instructor" violates foreign key constraint "instructor_dept_name_fkey"
> DETAIL: Key (dept_name)=(Astronomy) is not present in table "department".
> ```

## The lab schema uses all three behaviours
| Foreign key | Action | Delete a referenced row and… |
|---|---|---|
| `course.dept_name → department` | `on delete set null` | the course stays, with `dept_name` = NULL |
| `teaches.ID → instructor` | `on delete cascade` | the instructor's `teaches` rows are deleted too |
| `prereq.prereq_id → course` | *(none = reject)* | the delete is **refused** if a course is someone's prerequisite |

**SET NULL**: delete the Music department:
```sql
begin;
delete from department where dept_name = 'Music';
select course_id, title, dept_name from course where course_id = 'MU-199';
select ID, name, dept_name from instructor where ID = '15151';
rollback;
```

**Result** · 1 row

| course_id | title | dept_name |
|---|---|---|
| MU-199 | Music Video Production | null |

**Result** · 1 row

| id | name | dept_name |
|---|---|---|
| 15151 | Mozart | null |

**CASCADE** (and SET NULL on `advisor.i_ID`): delete Srinivasan:
```sql
begin;
delete from instructor where ID = '10101';     -- Srinivasan
select (select count(*) from teaches where ID = '10101')  as teaches_rows_left,
       (select i_ID from advisor where s_ID = '12345')     as shankar_advisor_now;
rollback;
```

**Result** · 1 row

| teaches_rows_left | shankar_advisor_now |
|---|---|
| 0 | null |

**Default (reject)**: delete CS-101, a prerequisite of four courses:
```sql
begin;
delete from course where course_id = 'CS-101';
rollback;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: update or delete on table "course" violates foreign key constraint "prereq_prereq_id_fkey" on table "prereq"
> DETAIL: Key (course_id)=(CS-101) is still referenced from table "prereq".
> ```

> [!note] Cascades chain
> Deleting a course cascades to its sections, which cascade to `teaches` and `takes`. One delete can touch many tables. Here it stopped at `prereq`, so **nothing** was deleted: the statement is atomic.

## The referenced columns must be a key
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

See [[A foreign key must reference a key]].

## Quiz
> [!question]- What happens by default when you delete a row still referenced by a foreign key?
> The delete is rejected (an error), and nothing changes.

> [!question]- With `on delete cascade` on `teaches.ID`, what happens to Srinivasan's `teaches` rows when he's deleted?
> They're deleted too.

> [!question]- Is a foreign-key column with value NULL a violation?
> No. NULL foreign keys automatically satisfy the constraint (unless the column is also `not null`).

## Related
- [[Foreign Keys and Referential Integrity]] (concept, Ch 2) · [[Deferred Constraint Checking]] · [[DELETE]] · [[Authorization on Schemas|REFERENCES privilege]]
