---
book: "6e §1.7.1"
chapter: 1
tags: [concept/intro]
aliases: [storage manager, buffer manager, file manager, data files, indices]
status: new
last_revised:
---
# Storage Manager

> [!tldr]
> The **storage manager** sits between the low-level data on disk and the queries above it. It **stores, retrieves and updates** data efficiently and enforces integrity and authorization at that level.
> It has **4 components** and manages **3 data structures**.

## 4 components
| Component | Job |
|---|---|
| **Authorization and integrity manager** | Checks integrity constraints and whether a user may access the data |
| **Transaction manager** | Keeps the database consistent despite failures, and makes concurrent transactions run without conflicts (see [[Transaction Management Overview]]) |
| **File manager** | Allocates disk space and manages the data structures on disk |
| **Buffer manager** | Fetches data from disk into main memory and decides what to keep cached. Critical, because databases are far larger than RAM |

## 3 data structures on disk
| Structure | Contents |
|---|---|
| **Data files** | The database itself (the table rows) |
| **Data dictionary** | Metadata: schema, constraints, authorization ([[Data Dictionary]]) |
| **Indices** | Fast access to rows with given values ([[Index Creation]]) |

> [!example] In PostgreSQL
> The *shared buffers* setting sizes the buffer pool. Each table and index is a file under the data directory (inside your Docker volume `postgres_data`). The catalog tables are the data dictionary.

## Quiz
> [!question]- List the 4 components of the storage manager.
> Authorization & integrity manager, transaction manager, file manager, buffer manager.

> [!question]- Which three data structures does the storage manager implement?
> Data files, the data dictionary, and indices.

## Related
- [[Query Processor]] (the other half of the DBMS) · [[Database Architecture]]
