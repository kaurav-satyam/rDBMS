---
book: "6e §2.4, Appendix A"
chapter: 2
tags: [lab, concept/relational-model]
aliases: [university database, book schema, schema diagram university, university schema]
status: new
last_revised:
---
# University Schema (Database System Concepts, 6e)

> [!tldr]
> **11 relations** about departments, instructors, students, courses, sections, classrooms and time slots.
> **Bold** attributes are the primary key. Arrows are foreign keys. `section.time_slot_id` is **not** a foreign key (see below).
> Data: [[University Sample Data]] · DDL: `Lab/sql/01_schema.sql` ([[Setup]]).

## Relation schemas (textbook notation)
| # | Relation schema | Primary key |
|---|---|---|
| 1 | classroom (**building, room_number**, capacity) | building, room_number |
| 2 | department (**dept_name**, building, budget) | dept_name |
| 3 | course (**course_id**, title, dept_name, credits) | course_id |
| 4 | instructor (**ID**, name, dept_name, salary) | ID |
| 5 | section (**course_id, sec_id, semester, year**, building, room_number, time_slot_id) | course_id, sec_id, semester, year |
| 6 | teaches (**ID, course_id, sec_id, semester, year**) | all five |
| 7 | student (**ID**, name, dept_name, tot_cred) | ID |
| 8 | takes (**ID, course_id, sec_id, semester, year**, grade) | first five |
| 9 | advisor (**s_ID**, i_ID) | s_ID |
| 10 | time_slot (**time_slot_id, day, start_hr, start_min**, end_hr, end_min) | first four |
| 11 | prereq (**course_id, prereq_id**) | both |

## Schema diagram
Dashed line = a referential-integrity constraint that **isn't** a foreign key.

```mermaid
erDiagram
    DEPARTMENT {
        string dept_name PK
        string building
        decimal budget
    }
    CLASSROOM {
        string building PK
        string room_number PK
        int capacity
    }
    COURSE {
        string course_id PK
        string title
        string dept_name FK
        int credits
    }
    INSTRUCTOR {
        string ID PK
        string name
        string dept_name FK
        decimal salary
    }
    SECTION {
        string course_id PK, FK
        string sec_id PK
        string semester PK
        int year PK
        string building FK
        string room_number FK
        string time_slot_id "not a FK"
    }
    TEACHES {
        string ID PK, FK
        string course_id PK, FK
        string sec_id PK, FK
        string semester PK, FK
        int year PK, FK
    }
    STUDENT {
        string ID PK
        string name
        string dept_name FK
        int tot_cred
    }
    TAKES {
        string ID PK, FK
        string course_id PK, FK
        string sec_id PK, FK
        string semester PK, FK
        int year PK, FK
        string grade
    }
    ADVISOR {
        string s_ID PK, FK
        string i_ID FK
    }
    TIME_SLOT {
        string time_slot_id PK
        string day PK
        int start_hr PK
        int start_min PK
        int end_hr
        int end_min
    }
    PREREQ {
        string course_id PK, FK
        string prereq_id PK, FK
    }

    DEPARTMENT ||--o{ COURSE : offers
    DEPARTMENT ||--o{ INSTRUCTOR : employs
    DEPARTMENT ||--o{ STUDENT : has
    COURSE ||--o{ SECTION : "offered as"
    CLASSROOM ||--o{ SECTION : hosts
    TIME_SLOT }o..o{ SECTION : "schedules (not FK)"
    INSTRUCTOR ||--o{ TEACHES : teaches
    SECTION ||--o{ TEACHES : "taught in"
    STUDENT ||--o{ TAKES : enrolls
    SECTION ||--o{ TAKES : "enrolled in"
    STUDENT ||--o| ADVISOR : "advised (s_ID)"
    INSTRUCTOR ||--o{ ADVISOR : "advises (i_ID)"
    COURSE ||--o{ PREREQ : "has prereq (course_id)"
    COURSE ||--o{ PREREQ : "is prereq (prereq_id)"
```

Original screenshot, kept for reference: ![[Pasted image 20261207163013.png|300]]

## Foreign keys and what happens on delete
| Referencing | Foreign key | References | On delete (lab DDL) |
|---|---|---|---|
| course | dept_name | department | set null |
| instructor | dept_name | department | set null |
| student | dept_name | department | set null |
| section | course_id | course | cascade |
| section | (building, room_number) | classroom | set null |
| teaches | (course_id, sec_id, semester, year) | section | cascade |
| teaches | ID | instructor | cascade |
| takes | (course_id, sec_id, semester, year) | section | cascade |
| takes | ID | student | cascade |
| advisor | s_ID | student (ID) | cascade |
| advisor | i_ID | instructor (ID) | set null |
| prereq | course_id | course | cascade |
| prereq | prereq_id | course | *no action → delete rejected* |

> [!warning] Correction: `section.time_slot_id` is NOT a foreign key
> The old version of this note listed `Section.time_slot_id → Time_slot(time_slot_id)`. The book's DDL deliberately has no such foreign key, because `time_slot_id` alone isn't a key of `time_slot` (each slot has one row per meeting day). PostgreSQL would reject it. It's the book's example of a **referential-integrity constraint that isn't a foreign key** ([[A foreign key must reference a key]]).

## Check constraints (from the DDL)
`budget > 0` · `credits > 0` · `salary > 29000` · `semester in ('Fall','Winter','Spring','Summer')` · `1701 < year < 2100` · `tot_cred >= 0` · hours 0–23 and minutes 0–59 in `time_slot` · `name not null` (instructor, student).

## Relationships in words
| Pair | Cardinality | Note |
|---|---|---|
| department – instructor / course / student | 1 : N | each belongs to one department |
| course – section | 1 : N | a section is one offering of a course in a semester and year |
| instructor – section (`teaches`) | M : N | `teaches` is the linking relation |
| student – section (`takes`) | M : N | `takes` also stores the grade |
| student – instructor (`advisor`) | N : 1 | `s_ID` is the key, so each student has **at most one** advisor |
| course – course (`prereq`) | M : N | both attributes reference `course` |

## Related
- [[Schema Diagrams]] · [[Keys]] · [[Foreign Keys and Referential Integrity]] · [[FOREIGN KEY Constraint]] · [[CHECK Constraint]]
