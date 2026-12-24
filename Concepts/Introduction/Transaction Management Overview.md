---
book: "6e §1.8"
chapter: 1
tags: [concept/intro]
aliases: [transaction management, ACID, atomicity, consistency, durability, recovery manager, concurrency-control manager]
status: new
last_revised:
---
# Transaction Management (Overview)

> [!tldr]
> A **transaction** is a set of operations that performs **one logical unit of work**, e.g. transfer 50 from account A to account B.
> The DBMS guarantees **atomicity** (all or nothing) and **durability** (committed changes survive failures). The *programmer* is responsible for **consistency**, i.e. each transaction preserves the database's rules.
> Two components do the work: the **recovery manager** and the **concurrency-control manager**.

## The properties (Ch 1 version)
| Property | Meaning | Funds-transfer example | Who ensures it |
|---|---|---|---|
| **Atomicity** | Either all of the transaction's effects happen or none do | Never "debited A but didn't credit B" | DBMS (recovery manager) |
| **Consistency** | A transaction run alone takes the database from one consistent state to another | A + B is the same before and after | Programmer + constraints |
| **Durability** | After successful completion, changes persist even if the system crashes | A committed transfer isn't lost on power failure | DBMS (recovery manager) |
| *Isolation* | Concurrent transactions don't see each other's half-finished work | Two transfers at once behave as if run one after the other | DBMS (concurrency control) |

These are the **ACID** properties. Isolation is mentioned here and formalised in Ch 14.

## Components
- **Recovery manager**: on failure, restores the database to the state before the failed transaction started (**failure recovery**).
- **Concurrency-control manager**: controls the interaction among concurrent transactions to keep the database consistent.
- Together these make up the **transaction manager** (one of the parts of the [[Storage Manager]]).

> [!example] See it in SQL
> `BEGIN; … COMMIT;` / `ROLLBACK;`. Try the funds-transfer demo in [[Transactions]].

## Quiz
> [!question]- Which ACID property is the programmer, not the DBMS, mainly responsible for?
> **Consistency**: the transaction's logic must preserve the database's correctness rules.

> [!question]- What do the recovery manager and the concurrency-control manager each do?
> Recovery: guarantees atomicity and durability despite failures. Concurrency control: keeps concurrent transactions from interfering with each other.

## Related
- [[Transactions]] (SQL, §4.3) · [[Why Database Systems]] (atomicity and concurrency problems)
