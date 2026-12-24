---
book: "6e §1.5.4"
chapter: 1
tags: [concept/intro]
aliases: [host language, ODBC, JDBC, embedded SQL, DML precompiler]
status: new
last_revised:
---
# Database Access from Application Programs

> [!tldr]
> SQL is **not Turing-complete**: some computations can't be written in SQL, and SQL can't handle user input, screen output or network communication.
> So real applications are written in a **host language** (C, C++, Java, Python…) and send SQL to the database.

## Two ways to send SQL from a program
| Approach | How it works | Examples |
|---|---|---|
| **API (library calls)** | The program calls functions that send DML/DDL to the database and fetch results | **ODBC** (C and others), **JDBC** (Java), psycopg (Python → PostgreSQL) |
| **Embedded SQL** | SQL is written inside the host-language source; a **DML precompiler** turns it into normal procedure calls | Embedded SQL in C (`ecpg` for PostgreSQL) |

```python
# Example: Python + psycopg against the lab database
import psycopg
with psycopg.connect("dbname=rdbms_lab user=developer password=local_dev_password host=localhost") as conn:
    rows = conn.execute(
        "select name from instructor where dept_name = %s", ("History",)
    ).fetchall()
```

> [!tip] Where this continues
> The book covers this properly in **Ch 5** (JDBC, ODBC, embedded SQL, functions and procedures). For Ch 1, just remember *why* host languages are needed.

## Quiz
> [!question]- Give two reasons application programs can't be written in SQL alone.
> SQL isn't Turing-complete (some computations are impossible), and it can't handle input/output, user interaction or networking.

> [!question]- What does a DML precompiler do?
> It converts the DML statements embedded in a host-language program into ordinary procedure calls in that language.

## Related
- [[DML - Data Manipulation Language]] · [[Database Architecture]] (two-tier and three-tier apps)
