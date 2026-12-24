---
book: "6e §1.3.3, §1.11"
chapter: 1
tags: [concept/intro]
aliases: [data model, relational model, E-R model, object-based model, semistructured model]
status: new
last_revised:
---
# Data Models

> [!tldr]
> A **data model** is a collection of conceptual tools for describing **data, relationships, semantics, and consistency constraints**.
> There are four families: **relational**, **entity-relationship (E-R)**, **object-based**, and **semistructured**. The older **network** and **hierarchical** models are now mostly history.

| Model | Idea | Where in the book |
|---|---|---|
| **Relational** | Data in **tables** (relations); each row is a record, each column an attribute. Record-based. Dominant today | Ch 2–6 |
| **Entity-Relationship (E-R)** | The world as **entities** (objects) and **relationships** among them; used for *design* | Ch 7 |
| **Object-based** | Extends E-R or relational with objects: encapsulation, methods, object identity (object-relational) | Ch 22 |
| **Semistructured** | Data items of the same type can have *different* attributes; XML is the main example | Ch 23 |
| Network / Hierarchical | Pre-relational models tied closely to the physical structure | historical |

> [!info] Book vs real world
> PostgreSQL is an **object-relational** system: relational at its core, with extras such as user-defined types, arrays, JSON and table inheritance. This vault sticks to the relational part.

## Quiz
> [!question]- Which data model is mainly used for database *design* rather than storage?
> The **E-R model**. Its diagrams are later converted into relational tables.

> [!question]- What makes semistructured data different from relational data?
> Individual items of the same type may have different sets of attributes (e.g. XML), instead of a fixed schema for every row.

## Related
- [[Tuple, Relation, and Attribute]] (the relational model in detail)
- [[Database Design Process]] · [[Data Mining, IR and Specialty Databases]]
