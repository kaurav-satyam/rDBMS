---
book: "6e §2.5"
chapter: 2
tags: [concept/relational-model]
aliases: [query language, procedural language, nonprocedural language, relational algebra, tuple relational calculus, domain relational calculus, pure languages]
status: new
last_revised:
---
# Relational Query Languages

> [!tldr]
> A **query language** is how users request information from the database.
> - **Procedural**: the user tells the system *what operations to perform, in which order*.
> - **Nonprocedural (declarative)**: the user describes *what* they want, not how to get it.
>
> The three **"pure"** relational languages: **relational algebra** (procedural), **tuple relational calculus** and **domain relational calculus** (both nonprocedural). SQL draws on all of them.

| Language | Style | Example idea | Book |
|---|---|---|---|
| **Relational algebra** | procedural: compose operators | σ, Π, ⋈, ∪, −, × | §2.6, Ch 6 |
| **Tuple relational calculus** | nonprocedural: describe tuples with a logical formula | $\{t \mid t \in instructor \land t[salary] > 80000\}$ | Ch 6 |
| **Domain relational calculus** | nonprocedural: variables range over attribute values | $\{\langle i,n,d,s \rangle \mid \langle i,n,d,s \rangle \in instructor \land s > 80000\}$ | Ch 6 |
| **SQL** | declarative, practical; includes extras (aggregation, updates…) | `select * from instructor where salary > 80000` | Ch 3–5 |

> [!note] "Pure" languages
> The pure languages are **terse and formal**. They have no syntactic sugar, aggregates or updates, which makes them ideal for reasoning about what queries *mean* and for building optimizers.

## Quiz
> [!question]- Is relational algebra procedural or nonprocedural?
> **Procedural**: an expression spells out the sequence of operations.

> [!question]- Name the three pure relational query languages.
> Relational algebra, tuple relational calculus, domain relational calculus.

## Related
- [[Relational Operations]] · [[DML - Data Manipulation Language]] · [[SQL Overview]]
