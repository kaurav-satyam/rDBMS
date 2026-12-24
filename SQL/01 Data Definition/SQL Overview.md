---
book: "6e §3.1"
chapter: 3
tags: [sql/overview]
aliases: [SQL, Structured Query Language, SQL standard, parts of SQL]
status: new
last_revised:
---
# SQL Overview

> [!tldr]
> **SQL** began at IBM in the early 1970s as **Sequel** (for System R) and is now an **ANSI/ISO standard** (SQL-86, -89, -92, :1999, :2003, :2006, :2008, …).
> It's more than a query language. It has **7 parts**: DDL, DML, integrity, view definition, transaction control, embedded/dynamic SQL, and authorization.

## The parts of SQL
| Part | What it does | Vault notes |
|---|---|---|
| **DDL** | define, delete and modify relation schemas | [[CREATE TABLE]], [[ALTER TABLE and DROP TABLE]] |
| **DML** | query, insert, delete, modify tuples | [[SELECT FROM WHERE]], [[INSERT]], [[DELETE]], [[UPDATE]] |
| **Integrity** | DDL commands for integrity constraints | [[Integrity Constraints]] |
| **View definition** | define views | [[Views]] |
| **Transaction control** | start and end transactions | [[Transactions]] |
| **Embedded and dynamic SQL** | SQL inside C, Java, … | [[Database Access from Application Programs]] (Ch 5) |
| **Authorization** | access rights to relations and views | [[Authorization]] |

## Standard vs dialects
Every product (PostgreSQL, Oracle, SQL Server, MySQL…) implements **most** of the standard, plus its own extensions, and sometimes leaves out a feature.

> [!info] Book vs PostgreSQL
> PostgreSQL follows the standard closely. Things the book shows that PostgreSQL does **not** support are tagged `pg-differs` in this vault (search `tag:#pg-differs`). Main ones:
> - `UNIQUE (subquery)` → [[UNIQUE Predicate]]
> - `CREATE ASSERTION` → [[Assertions]]
> - subqueries in `CHECK` → [[CHECK Constraint]]
> - `create type … as numeric final` → [[User-Defined Types and Domains]]

## Lab conventions in this vault
- Every example runs on the book's University database, loaded by [[Setup]]. Results come from real PostgreSQL 18 runs.
- Examples that change data are wrapped in `begin; … rollback;`, so you can paste them into your lab without changing anything.
- SQL keywords are **case-insensitive**: `SELECT` = `select`. Identifiers are case-insensitive too unless quoted, which is why `ID` shows up as `id` in result headers.

## Quiz
> [!question]- Name the seven parts of SQL listed in §3.1.
> DDL, DML, integrity, view definition, transaction control, embedded & dynamic SQL, authorization.

> [!question]- What was SQL's original name?
> **Sequel**, from IBM's System R project.

## Related
- [[SQL Syntax Quick Reference]] · [[SQL Logical Query Order]] · [[Relational Query Languages]]
