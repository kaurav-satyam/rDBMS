---
book: "6e §2.3"
chapter: 2
tags: [concept/relational-model]
aliases: [superkey, candidate key, primary key, primary key constraint, composite key]
status: new
last_revised:
---
# Keys: Superkey, Candidate Key, Primary Key

> [!tldr]
> - **Superkey**: a set of one or more attributes whose values **uniquely identify** a tuple.
> - **Candidate key**: a **minimal** superkey; no proper subset of it is a superkey.
> - **Primary key**: the candidate key the designer **chooses** as the main way to identify tuples.
> - A key is a property of the **relation schema** (it must hold for *every possible* instance), not of the current data.

## Example on `instructor(ID, name, dept_name, salary)`
| Attribute set | Superkey? | Candidate key? |
|---|---|---|
| `{ID}` | ✅ | ✅ (minimal) → chosen as **primary key** |
| `{ID, name}` | ✅ (contains ID) | ❌ not minimal |
| `{name}` | ❌ in general: two instructors can share a name | ❌ |
| `{name, dept_name}` | ❌ unless the university guarantees uniqueness | ❌ |

## Keys describe all instances, not today's data
Right now every instructor name happens to be unique:

```sql
select count(*)             as rows,
       count(distinct ID)   as distinct_ids,
       count(distinct name) as distinct_names
from instructor;
```

**Result** · 1 row

| rows | distinct_ids | distinct_names |
|---|---|---|
| 12 | 12 | 12 |

…but that's a coincidence of this **instance**. `name` is not a key, so a second "Gold" is perfectly legal:

```sql
begin;
-- a second instructor called 'Gold' is perfectly legal: name is NOT a key
insert into instructor values ('99003', 'Gold', 'Biology', 70000);
select ID, name, dept_name from instructor where name = 'Gold' order by ID;
rollback;
```

**Result** · 2 rows

| id | name | dept_name |
|---|---|---|
| 33456 | Gold | Physics |
| 99003 | Gold | Biology |

## Composite primary keys in the University schema
| Relation | Primary key |
|---|---|
| `section` | `(course_id, sec_id, semester, year)` |
| `takes`, `teaches` | `(ID, course_id, sec_id, semester, year)` |
| `time_slot` | `(time_slot_id, day, start_hr, start_min)` |
| `classroom` | `(building, room_number)` |

The **primary key constraint** forbids two tuples from having the same values on *all* primary-key attributes. Trying it:

```sql
insert into instructor values ('10101', 'Duplicate', 'Comp. Sci.', 50000);
```

> [!failure] PostgreSQL error
> ```text
> ERROR: duplicate key value violates unique constraint "instructor_pkey"
> DETAIL: Key (id)=(10101) already exists.
> ```

> [!tip] Choosing a primary key (book's advice)
> Pick attributes whose values **never or very rarely change**. A person's address is a bad key; an assigned ID is a good one.

## Quiz
> [!question]- Is `{ID, name}` a superkey of `instructor`? A candidate key?
> A superkey, yes (it contains the key `ID`). Not a candidate key, because it isn't minimal.

> [!question]- All 12 instructor names are distinct. Is `name` a candidate key?
> No. Keys are constraints on **every legal instance**; the current data being unique proves nothing.

> [!question]- What is the primary key of `section`, and why does it need four attributes?
> `(course_id, sec_id, semester, year)`. The same course and section number repeat every semester and year, so all four are needed to identify one offering.

## Related
- [[Foreign Keys and Referential Integrity]] · [[CREATE TABLE]] · [[UNIQUE Constraint]] · [[Schema Diagrams]]
