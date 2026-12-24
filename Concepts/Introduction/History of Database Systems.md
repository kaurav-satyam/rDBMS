---
book: "6e §1.13"
chapter: 1
tags: [concept/intro]
aliases: [database history, Codd, System R, Ingres]
status: new
last_revised:
---
# History of Database Systems

> [!tldr]
> Tapes → disks (network and hierarchical models) → **Codd's relational model (1970)** → relational systems dominate (1980s) → decision support and the web (1990s) → XML, open source and huge-scale data (2000s).

| Era | What happened |
|---|---|
| **1950s – early 1960s** | Magnetic tapes and punched cards; data processed **sequentially**, in the order stored |
| **Late 1960s – 1970s** | Hard disks allow **direct access**. **Network** and **hierarchical** models. **1970: Edgar Codd** defines the **relational model** (Turing Award 1981). Research prototypes: IBM **System R** and UC Berkeley **Ingres** |
| **1980s** | Relational systems become efficient and commercially dominant (DB2, Oracle, Ingres…). Research on parallel and distributed databases and object-oriented databases |
| **1990s** | SQL used for **decision support** and analytics; data warehousing; parallel DBs. The **web** explodes, so databases need to be available 24×7 with web interfaces |
| **2000s** | **XML** and XQuery; **open-source** databases (PostgreSQL, MySQL) become widely used; specialized systems for analytics (column stores) and massive web-scale data storage |

> [!info] PostgreSQL's roots
> PostgreSQL grew out of the **POSTGRES** project at UC Berkeley, the successor of **Ingres** (hence the name "Post-Ingres"). The database in your lab is a direct descendant of one of the two famous 1970s prototypes.

## Quiz
> [!question]- Who proposed the relational model, and when?
> **Edgar F. Codd**, in **1970**, at IBM.

> [!question]- Name the two famous relational prototypes of the 1970s.
> **System R** (IBM) and **Ingres** (UC Berkeley).

## Related
- [[Data Models]] · [[SQL Overview]] (SQL's own history)
