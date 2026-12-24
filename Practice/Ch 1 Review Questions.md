---
book: "6e Ch 1"
chapter: 1
tags: [practice]
aliases: [chapter 1 questions, introduction review]
status: new
last_revised:
---
# Ch 1 Review Questions

> [!tldr] How to use this
> Answer out loud or on paper **before** opening the answer. Questions marked ⭐ come up most often in exams and interviews. Each answer links to its note.

## Purpose and abstraction
**1.** ⭐ List the disadvantages of keeping organisational data in a file-processing system instead of a DBMS.
> [!example]- Answer
> Redundancy & inconsistency, difficulty accessing data, data isolation, integrity problems, atomicity problems, concurrent-access anomalies, security problems. → [[Why Database Systems]]

**2.** Give a university example of a concurrent-access anomaly.
> [!example]- Answer
> Two advisers update a student's `tot_cred` at the same time; both read 50, one adds 3 and the other adds 4, and the last write wins (54 or 53 instead of 57). → [[Why Database Systems]]

**3.** ⭐ Name and explain the three levels of data abstraction.
> [!example]- Answer
> Physical (how data is stored), logical (what data is stored and how it relates), view (part of the database for a particular user). → [[Data Abstraction and Data Independence]]

**4.** ⭐ What is physical data independence? Give an example.
> [!example]- Answer
> Changing the physical schema without changing application programs, e.g. adding an index on `student.dept_name`: every query still works, only faster. → [[Data Abstraction and Data Independence]]

**5.** Distinguish *schema* and *instance*, using a programming-language analogy.
> [!example]- Answer
> Schema = type/variable declaration (design, rarely changes); instance = the variable's current value (data at a moment). → [[Instances and Schemas]]

## Models and languages
**6.** Name four data models and say what each is mainly used for.
> [!example]- Answer
> Relational (storing and querying in tables), E-R (conceptual design), object-based (objects, methods, object-relational systems), semistructured (XML, flexible attributes). → [[Data Models]]

**7.** ⭐ Procedural vs declarative DML: which is SQL, and why is it harder to implement?
> [!example]- Answer
> SQL is declarative: the user says *what*, the system must work out *how*, which requires query optimisation. → [[DML - Data Manipulation Language]]

**8.** What does the DDL's output get stored in, and what four kinds of information does the book list there?
> [!example]- Answer
> The data dictionary: domain constraints, referential integrity, assertions, authorization. → [[Data Dictionary]]

**9.** Why can't applications be written entirely in SQL?
> [!example]- Answer
> SQL isn't Turing-complete and has no input/output or user interaction; it's embedded in or called from a host language via APIs (ODBC/JDBC) or embedded SQL. → [[Database Access from Application Programs]]

## System structure
**10.** ⭐ List the four components of the storage manager and the three data structures it manages.
> [!example]- Answer
> Authorization & integrity manager, transaction manager, file manager, buffer manager; data files, data dictionary, indices. → [[Storage Manager]]

**11.** What are the three components of the query processor? Which one does query optimisation?
> [!example]- Answer
> DDL interpreter, DML compiler (does optimisation, choosing the lowest-cost evaluation plan), query evaluation engine. → [[Query Processor]]

**12.** ⭐ Define atomicity, consistency, durability. Which is the programmer's responsibility?
> [!example]- Answer
> Atomicity: all or nothing. Consistency: preserves the database's correctness. Durability: committed changes survive failures. Consistency is mainly the programmer's job. → [[Transaction Management Overview]]

**13.** Two-tier vs three-tier architecture: where does the business logic live?
> [!example]- Answer
> Two-tier: in the client application, which talks to the DB directly. Three-tier: in the application server (middle tier). → [[Database Architecture]]

## Design, people and history
**14.** Give two problems with a table that stores each instructor's department building and budget in every instructor row.
> [!example]- Answer
> Redundancy (and the update anomalies and inconsistency that follow); can't represent a department with no instructors without NULLs. → [[Database Design Process]]

**15.** List the DBA's main functions.
> [!example]- Answer
> Schema definition, storage structure and access-method definition, schema and physical-organisation modification, granting authorization, routine maintenance (backups, disk space, monitoring). → [[Database Users and Administrators]]

**16.** Who proposed the relational model, and which two 1970s prototypes proved it practical?
> [!example]- Answer
> E. F. Codd (1970); IBM System R and Berkeley Ingres. → [[History of Database Systems]]

## Related
- [[Book Map]] · [[Ch 2 Review Questions]]
