---
book: "6e §1.9"
chapter: 1
tags: [concept/intro]
aliases: [two-tier architecture, three-tier architecture, client-server, application server, system structure]
status: new
last_revised:
---
# Database Architecture

> [!tldr]
> A database system can be **centralized**, **client-server**, **parallel**, or **distributed**.
> Applications are usually **two-tier** (client talks to the database directly) or **three-tier** (client → **application server** holding the business logic → database). Big web apps are three-tier.

## Two-tier vs three-tier
```mermaid
flowchart LR
    subgraph two["Two-tier"]
        A1["client<br/>application"] -- "ODBC / JDBC" --> D1[("database server")]
    end
    subgraph three["Three-tier"]
        A2["client<br/>(browser / app)"] --> S2["application server<br/>business logic"] --> D2[("database server")]
    end
```

| | Two-tier | Three-tier |
|---|---|---|
| Business logic lives in | the client application | the **application server** |
| Client talks to | the database (via ODBC/JDBC) | the application server only |
| Good for | small apps and internal tools | the web: better security, scalability and maintainability |

## Overall system structure (Figure 1.5 in the book)
Users → interfaces → **query processor** → **storage manager** → disk:

| User type | Uses |
|---|---|
| Naive users (clerks, web users) | application interfaces |
| Application programmers | write application programs |
| Sophisticated users (analysts) | query tools |
| Database administrators | administration tools |

See [[Database Users and Administrators]], [[Query Processor]], [[Storage Manager]].

> [!example] Your lab
> DBeaver or psql → PostgreSQL in Docker is **two-tier**: the client sends SQL straight to the server on port 5432 ([[Setup]]).

## Quiz
> [!question]- Where is the business logic in a three-tier architecture?
> In the **application server** (middle tier), not in the client or the database.

> [!question]- Name the four database-system architectures in §1.9.
> Centralized, client-server, parallel, distributed.

## Related
- [[Database Access from Application Programs]] · [[Transaction Management Overview]]
