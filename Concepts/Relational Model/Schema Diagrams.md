---
book: "6e §2.4"
chapter: 2
tags: [concept/relational-model]
aliases: [schema diagram, ER diagram vs schema diagram]
status: new
last_revised:
---
# Schema Diagrams

> [!tldr]
> A **schema diagram** draws the database schema:
> - each **relation** is a box with its name on top and its attributes inside;
> - **primary-key** attributes are **underlined**;
> - each **foreign key** is an **arrow** from the referencing attribute(s) to the primary key of the referenced relation.
>
> Referential-integrity constraints that aren't foreign keys (like `section.time_slot_id`) are **not** drawn as arrows.

## The University schema diagram
The full diagram is in [[University Schema]].

![[Pasted image 20261207163013.png]]

## Schema diagram ≠ E-R diagram
| | Schema diagram (Ch 2) | E-R diagram (Ch 7) |
|---|---|---|
| Shows | **relations** (tables) as implemented | **entity sets** and **relationship sets** (conceptual design) |
| Foreign keys | shown explicitly, as attributes + arrows | not shown as attributes; relationships are diamonds |
| Used for | understanding and querying an existing database | designing a new database |

> [!warning] Naming
> Your old "Book Schemas" note called the Mermaid drawing an "ER diagram". It's really a **schema diagram**: it shows tables and foreign-key columns. Mermaid just happens to call its syntax `erDiagram`.

## Quiz
> [!question]- How are primary keys and foreign keys shown in a schema diagram?
> Primary keys are underlined. Foreign keys are arrows from the referencing attributes to the referenced relation's primary key.

> [!question]- Is `section.time_slot_id → time_slot` drawn as an arrow in the book's schema diagram?
> No. It's not a foreign key, so it isn't drawn as one ([[Foreign Keys and Referential Integrity]]).

## Related
- [[University Schema]] · [[Keys]] · [[Database Design Process]]
