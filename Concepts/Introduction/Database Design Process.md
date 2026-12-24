---
book: "6e §1.6"
chapter: 1
tags: [concept/intro]
aliases: [database design, conceptual design, logical design, physical design, normalization intro, E-R intro]
status: new
last_revised:
---
# Database Design Process

> [!tldr]
> Design goes **requirements → conceptual design → logical design → physical design**.
> At the conceptual stage, the two main tools are the **E-R model** (Ch 7) and **normalization** (Ch 8). Both aim to avoid **redundancy** and represent everything you need.

## Phases (§1.6.1)
| Phase | Output | Main question |
|---|---|---|
| 1. **Requirements** | Specification of user requirements (from interviews with domain experts and users) | What data is needed? |
| 2. **Conceptual design** | Conceptual schema (e.g. an E-R diagram) plus a **specification of functional requirements** (operations/transactions) | Which entities, attributes and relationships? |
| 3. **Logical design** | Schema in the implementation data model, e.g. relational tables | How does the conceptual schema map to tables? |
| 4. **Physical design** | File organisation, indices | How is it stored efficiently? |

## The University requirements (§1.6.2), in short
Departments (name, building, budget) · instructors (ID, name, department, salary) · courses (ID, title, department, credits, **prerequisites**) · students (ID, name, department, total credits) · **sections** of courses (semester, year, building, room, time slot) · instructors **teach** sections · students **take** sections and get grades · classrooms with capacity · time slots.
→ This becomes the 11-table [[University Schema]].

## E-R model in one paragraph (§1.6.3)
An **entity** is a distinguishable "thing" (a particular instructor); an **entity set** is all things of the same type. A **relationship** associates entities (an instructor is a *member* of a department). An E-R diagram shows entity sets as boxes and relationship sets as diamonds. Constraints such as **mapping cardinalities** (e.g. each instructor belongs to *one* department) are part of the model.

## Why normalization? A bad design (§1.6.4)
Suppose instructor and department data were merged into one table:

| ID | name | salary | dept_name | building | budget |
|---|---|---|---|---|---|
| 22222 | Einstein | 95000 | Physics | Watson | 70000 |
| 33456 | Gold | 87000 | Physics | Watson | **70000** |
| 12121 | Wu | 90000 | Finance | Painter | 120000 |

Problems:
1. **Repetition**: Physics' building and budget are stored once per instructor, so updating the budget means updating many rows, and a missed row makes the data inconsistent.
2. **Can't represent some facts**: a new department with no instructors yet would need NULLs for ID, name and salary.

Normalization (via *functional dependencies*) splits this into `instructor` and `department`, which is exactly what the book's schema does.

## Quiz
> [!question]- What are the two outputs of conceptual design?
> The conceptual schema (e.g. an E-R diagram) and the **specification of functional requirements** (the kinds of operations users will run).

> [!question]- Give the two problems with storing department building/budget inside each instructor row.
> Redundancy (and the update anomalies and inconsistency that follow), and the inability to represent a department that has no instructors without using NULLs.

## Related
- [[Data Models]] · [[Schema Diagrams]] · [[University Schema]] · [[Keys]]
