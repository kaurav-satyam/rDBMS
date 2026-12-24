---
book: "6e §1.1–1.2"
chapter: 1
tags: [concept/intro]
aliases: [DBMS, purpose of database systems, file processing system]
status: new
last_revised:
---
# Why Database Systems

> [!tldr]
> A **DBMS** is a collection of interrelated data plus a set of programs to access it, giving a **convenient and efficient** way to store and retrieve data.
> It exists because the older approach (data in separate files, each with its own programs) causes **7 classic problems**.

## Where databases are used (§1.1)
Enterprise information (sales, accounting, HR, manufacturing), banking and finance, universities, airlines, telecom. You use them all the time through web pages and apps, without seeing the database underneath.

## The 7 problems with file-processing systems (§1.2)

| # | Problem | University example |
|---|---|---|
| 1 | **Data redundancy and inconsistency** | A student's address is stored in both the Music and Maths files; one copy gets updated, the other doesn't |
| 2 | **Difficulty accessing data** | "Students in Comp. Sci. living in postal code X" needs a new program if nobody wrote one |
| 3 | **Data isolation** | Data is spread over files in different formats, so it's hard to write a program that combines it |
| 4 | **Integrity problems** | Rules like "budget > 0" are buried in program code, so adding a rule means changing many programs |
| 5 | **Atomicity problems** | A crash in the middle of a fund transfer leaves money taken out of A but never added to B |
| 6 | **Concurrent-access anomalies** | Two clerks read balance 10,000 at the same time and both write it back, so one update is lost |
| 7 | **Security problems** | Payroll staff should see salaries but not grades; that's hard to enforce in ad-hoc programs |

> [!tip] Memory hook: **"RDD-I-ACS"**
> **R**edundancy, **D**ifficult access, **D**ata isolation, **I**ntegrity, **A**tomicity, **C**oncurrency, **S**ecurity.

Each later topic in the book fixes one of these:

- integrity → [[Integrity Constraints]]
- atomicity and concurrency → [[Transaction Management Overview]]
- security → [[Authorization]]
- difficult access → declarative queries ([[DML - Data Manipulation Language]])

## Quiz
> [!question]- Name the seven drawbacks of file-processing systems.
> Redundancy & inconsistency, difficulty accessing data, data isolation, integrity problems, atomicity problems, concurrent-access anomalies, security problems.

> [!question]- Which drawback is a crash during a funds transfer an example of?
> **Atomicity**: the transfer must happen completely or not at all.

> [!question]- Why is "integrity constraints hidden inside application code" a problem?
> Adding or changing a rule means finding and editing every program. A DBMS stores constraints centrally, in the [[Data Dictionary]], and enforces them for every program.

## Related
- Next: [[Data Abstraction and Data Independence]]
- [[Database Users and Administrators]] · [[History of Database Systems]]
