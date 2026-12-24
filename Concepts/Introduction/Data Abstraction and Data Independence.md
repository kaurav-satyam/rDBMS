---
book: "6e §1.3.1"
chapter: 1
tags: [concept/intro]
aliases: [levels of abstraction, physical level, logical level, view level, data independence, physical data independence]
status: new
last_revised:
---
# Data Abstraction and Data Independence

> [!tldr]
> A DBMS hides complexity in **three levels**: **physical** (how it's stored), **logical** (what is stored and how it relates), and **view** (the part one user sees).
> **Physical data independence** means you can change the physical level without rewriting programs written against the logical level.

## The three levels

```mermaid
flowchart TB
    V1["View 1<br/>e.g. clerk: no salaries"] --> L
    V2["View 2"] --> L
    V3["View n"] --> L
    L["Logical level<br/>tables, attributes, relationships"] --> P["Physical level<br/>files, blocks, bytes, indices"]
```

| Level | Describes | Who works here | University example |
|---|---|---|---|
| **Physical** | *How* data is stored: blocks of bytes, file organisation, indices | DBMS developers | `instructor` records stored as consecutive bytes in a file |
| **Logical** | *What* data is stored and the relationships between it | DBAs and designers | `instructor(ID, name, dept_name, salary)` |
| **View** | Only *part* of the database, tailored to a user | End users and applications | A registrar view without the `salary` column |

**Programming analogy (from the book):** a record type declared in a program is the logical level. How the compiler lays it out in memory is the physical level. A program that can only see some of the fields is a view.

## Data independence
- **Physical data independence**: changing the physical schema (e.g. adding an index or moving to a different file layout) doesn't require changing application programs. The book defines this one explicitly (§1.3.2).
- **Logical data independence** (common exam term): changing the logical schema (e.g. adding a column) without breaking views or applications. It's harder to achieve than physical independence.

> [!example] See it in PostgreSQL
> `CREATE INDEX` changes only the physical level ([[Index Creation]]). Every query you have already written keeps working unchanged; it may just get faster.

## Quiz
> [!question]- At which level would you describe "instructor has ID, name, dept_name, salary"?
> **Logical** level.

> [!question]- What does physical data independence buy you?
> You can reorganise storage (indices, file structures) without rewriting the application programs.

> [!question]- Which level does a SQL view (`create view`) belong to?
> The **view** level. See [[Views]].

## Related
- [[Instances and Schemas]] · [[Data Models]] · [[Views]] · [[Storage Manager]]
