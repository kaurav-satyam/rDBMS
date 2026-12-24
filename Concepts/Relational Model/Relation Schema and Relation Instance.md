---
book: "6e §2.2"
chapter: 2
tags: [concept/relational-model]
aliases: [database schema, relation schema, relation instance, database instance]
status: new
last_revised:
---
# Relation Schema and Relation Instance

> [!tldr]
> - **Relation schema**: the relation's name and its list of attributes (with domains), e.g. `department (dept_name, building, budget)`. Like a **type definition**.
> - **Relation instance**: the set of tuples in the relation at a given moment. Like a **variable's current value**.
> - **Database schema** = the logical design of the whole database; **database instance** = a snapshot of all its data.

## Notation
```text
department (dept_name, building, budget)
instructor (ID, name, dept_name, salary)
```
Underlining the primary key is the textbook convention: <u>dept_name</u>, <u>ID</u> ([[Keys]]).

## The schema as stored in PostgreSQL
```sql
select column_name, data_type, character_maximum_length as max_len,
       numeric_precision as prec, numeric_scale as scale
from information_schema.columns
where table_name = 'department'
order by ordinal_position;
```

**Result** · 3 rows

| column_name | data_type | max_len | prec | scale |
|---|---|---|---|---|
| dept_name | character varying | 20 | null | null |
| building | character varying | 15 | null | null |
| budget | numeric | null | 12 | 2 |

The **instance** of `department` is its 7 rows ([[University Sample Data#department]]). Insert an 8th department and the instance changes, but the schema doesn't.

## Shared attributes connect relations
`dept_name` appears in both `department` and `instructor`. Using the **same attribute name** in different schemas is how the relational model links them: to find the building of Einstein's department, match `instructor.dept_name` with `department.dept_name` ([[Relational Operations]], [[Natural Join]]).

## Why not one big relation?
Storing department info inside each instructor tuple repeats it and can't represent departments with no instructors. See the bad-design example in [[Database Design Process]].

## Quiz
> [!question]- Which changes over time: the relation schema or the relation instance?
> The **instance**. The schema stays the same unless you `ALTER` the table.

> [!question]- Write the relation schema of `section` in the textbook notation.
> `section (course_id, sec_id, semester, year, building, room_number, time_slot_id)`

## Related
- [[Instances and Schemas]] (the Ch 1 version) · [[Schema Diagrams]] · [[University Schema]]
