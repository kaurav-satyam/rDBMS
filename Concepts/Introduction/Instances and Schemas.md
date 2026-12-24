---
book: "6e §1.3.2"
chapter: 1
tags: [concept/intro]
aliases: [schema, instance, physical schema, logical schema, subschema]
status: new
last_revised:
---
# Instances and Schemas

> [!tldr]
> **Schema** = the overall *design* of the database. It changes rarely.
> **Instance** = the *data* stored at a particular moment. It changes all the time.
> Analogy: a schema is a variable's **type declaration**; an instance is the variable's **current value**.

## Kinds of schema (one per abstraction level)
| Schema | Level | Example |
|---|---|---|
| **Physical schema** | physical | how `instructor` is laid out in files, which indices exist |
| **Logical schema** | logical | `instructor(ID, name, dept_name, salary)`, the most important one for programmers |
| **Subschemas** | view | the different views offered to different users |

## In the University database
- Schema: the 11 `CREATE TABLE` statements in [[Setup|Lab/sql/01_schema.sql]].
- Instance: the rows currently in those tables (see [[University Sample Data]]). Insert a row and the instance changes, but the schema doesn't.

```sql
select instructor.name
from instructor
where instructor.dept_name = 'History';
```

**Result** · 2 rows

| name |
|---|
| El Said |
| Califieri |

Running the same query on a different **instance** gives different rows, even though the **schema** is the same.

## Quiz
> [!question]- Does an `INSERT` change the schema or the instance?
> The **instance**. `CREATE TABLE` / `ALTER TABLE` change the schema.

> [!question]- Which schema is most important to application programmers, and why?
> The **logical** schema. Programs are written against it, and physical data independence means they don't depend on the physical schema.

## Related
- [[Data Abstraction and Data Independence]] · [[Relation Schema and Relation Instance]] (the same idea for one relation, Ch 2)
