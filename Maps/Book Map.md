---
tags: [map]
aliases: [book map, table of contents, DSC 6e map, chapters]
---
# 📖 Book Map: Database System Concepts, 6th edition

> [!tldr]
> The book's table of contents for Ch 1–4, with every section linked to its note.
> Section numbers are 6e. The 7th edition renumbers most chapters.

## Chapter 1: Introduction
| § | Section | Note |
|---|---|---|
| 1.1–1.2 | Database-System Applications · Purpose of Database Systems | [[Why Database Systems]] |
| 1.3.1 | Data Abstraction | [[Data Abstraction and Data Independence]] |
| 1.3.2 | Instances and Schemas | [[Instances and Schemas]] |
| 1.3.3 | Data Models | [[Data Models]] |
| 1.4.1 | Data-Manipulation Language | [[DML - Data Manipulation Language]] |
| 1.4.2 | Data-Definition Language | [[DDL - Data Definition Language]] · [[Data Dictionary]] |
| 1.5.1–1.5.3 | Relational Databases: tables, DML, DDL | [[DML - Data Manipulation Language]] · [[DDL - Data Definition Language]] |
| 1.5.4 | Database Access from Application Programs | [[Database Access from Application Programs]] |
| 1.6 | Database Design (process, university example, E-R, normalization) | [[Database Design Process]] |
| 1.7.1 | Storage Manager | [[Storage Manager]] |
| 1.7.2 | The Query Processor | [[Query Processor]] |
| 1.8 | Transaction Management | [[Transaction Management Overview]] |
| 1.9 | Database Architecture | [[Database Architecture]] |
| 1.10–1.11 | Data Mining and Information Retrieval · Specialty Databases | [[Data Mining, IR and Specialty Databases]] · [[Data Models]] |
| 1.12 | Database Users and Administrators | [[Database Users and Administrators]] |
| 1.13 | History of Database Systems | [[History of Database Systems]] |
| ✍️ | Practice | [[Ch 1 Review Questions]] |

## Chapter 2: Introduction to the Relational Model
| § | Section | Note |
|---|---|---|
| 2.1 | Structure of Relational Databases | [[Tuple, Relation, and Attribute]] · [[Domain and Atomicity]] |
| 2.2 | Database Schema | [[Relation Schema and Relation Instance]] |
| 2.3 | Keys | [[Keys]] · [[Foreign Keys and Referential Integrity]] |
| 2.4 | Schema Diagrams | [[Schema Diagrams]] · [[University Schema]] |
| 2.5 | Relational Query Languages | [[Relational Query Languages]] |
| 2.6 | Relational Operations | [[Relational Operations]] |
| ✍️ | Practice | [[Ch 2 Review Questions]] |

## Chapter 3: Introduction to SQL
| § | Section | Note |
|---|---|---|
| 3.1 | Overview of the SQL Query Language | [[SQL Overview]] |
| 3.2.1 | Basic Types | [[SQL Basic Types]] |
| 3.2.2 | Basic Schema Definition | [[CREATE TABLE]] · [[ALTER TABLE and DROP TABLE]] |
| 3.3.1 | Queries on a Single Relation | [[SELECT FROM WHERE]] |
| 3.3.2 | Queries on Multiple Relations | [[Queries on Multiple Relations]] |
| 3.3.3 | Natural Join | [[Natural Join]] |
| 3.4.1 | The Rename Operation | [[Rename with AS]] |
| 3.4.2 | String Operations | [[String Operations and LIKE]] |
| 3.4.3 | Attribute Specification in Select Clause | [[SELECT FROM WHERE]] |
| 3.4.4 | Ordering the Display of Tuples | [[ORDER BY]] |
| 3.4.5 | Where Clause Predicates | [[BETWEEN and Row Comparison]] · [[Predicates]] |
| 3.5 | Set Operations (union, intersect, except) | [[Set Operations]] |
| 3.6 | Null Values | [[NULL Values]] · [[Three-Valued Logic]] |
| 3.7.1 | Basic Aggregation | [[Aggregate Functions]] |
| 3.7.2 | Aggregation with Grouping | [[GROUP BY]] |
| 3.7.3 | The Having Clause | [[HAVING]] |
| 3.7.4 | Aggregation with Null and Boolean Values | [[Aggregation with NULL and Boolean Values]] |
| 3.8 | Nested Subqueries (overview) | [[Nested Subqueries]] |
| 3.8.1 | Set Membership | [[IN and NOT IN]] |
| 3.8.2 | Set Comparison | [[SOME, ANY and ALL]] |
| 3.8.3 | Test for Empty Relations | [[EXISTS and NOT EXISTS]] · [[Correlated Subqueries]] |
| 3.8.4 | Test for the Absence of Duplicate Tuples | [[UNIQUE Predicate]] |
| 3.8.5 | Subqueries in the From Clause | [[Subqueries in FROM]] |
| 3.8.6 | The With Clause | [[WITH Clause]] |
| 3.8.7 | Scalar Subqueries | [[Scalar Subqueries]] |
| 3.9.1 | Deletion | [[DELETE]] |
| 3.9.2 | Insertion | [[INSERT]] |
| 3.9.3 | Updates | [[UPDATE]] · [[CASE Expression]] |
| ✍️ | Practice | [[Ch 3 SQL Exercises]] |

## Chapter 4: Intermediate SQL
| § | Section | Note |
|---|---|---|
| 4.1 | Join Expressions (overview) | [[Joins]] · [[Joins at a Glance]] |
| 4.1.1 | Join Conditions | [[Join Conditions - ON and USING]] |
| 4.1.2 | Outer Joins | [[Outer Joins]] |
| 4.1.3 | Join Types and Conditions | [[Joins]] |
| 4.2.1–4.2.2 | View Definition · Using Views in SQL Queries | [[Views]] |
| 4.2.3 | Materialized Views | [[Materialized Views]] |
| 4.2.4 | Update of a View | [[Updatable Views]] |
| 4.3 | Transactions | [[Transactions]] |
| 4.4.1 | Constraints on a Single Relation | [[Integrity Constraints]] |
| 4.4.2 | Not Null Constraint | [[NOT NULL Constraint]] |
| 4.4.3 | Unique Constraint | [[UNIQUE Constraint]] |
| 4.4.4 | The check Clause | [[CHECK Constraint]] |
| 4.4.5 | Referential Integrity | [[FOREIGN KEY Constraint]] |
| 4.4.6 | Integrity Constraint Violation During a Transaction | [[Deferred Constraint Checking]] |
| 4.4.7 | Complex Check Conditions and Assertions | [[Assertions]] |
| 4.5.1 | Date and Time Types in SQL | [[Date and Time Types]] |
| 4.5.2 | Default Values | [[Default Values]] |
| 4.5.3 | Index Creation | [[Index Creation]] |
| 4.5.4 | Large-Object Types | [[Large-Object Types]] |
| 4.5.5 | User-Defined Types | [[User-Defined Types and Domains]] |
| 4.5.6 | Create Table Extensions | [[CREATE TABLE LIKE and AS]] |
| 4.5.7 | Schemas, Catalogs, and Environments | [[Schemas, Catalogs, and Environments]] |
| 4.6 | Authorization (overview) | [[Authorization]] |
| 4.6.1 | Granting and Revoking of Privileges | [[GRANT and REVOKE]] |
| 4.6.2 | Roles | [[Roles]] |
| 4.6.3 | Authorization on Views | [[Authorization on Views]] |
| 4.6.4 | Authorizations on Schema | [[Authorization on Schemas]] |
| 4.6.5–4.6.6 | Transfer of Privileges · Revoking of Privileges | [[Grant Option and Revoking Privileges]] |
| ✍️ | Practice | [[Ch 4 SQL Exercises]] |

## Coming next (not written yet)
| Ch | Title | Main topics |
|---|---|---|
| 5 | Advanced SQL | JDBC/ODBC, embedded SQL, functions & procedures, **triggers**, **recursive queries** (`with recursive` on `prereq`), **ranking & windowing**, OLAP |
| 6 | Formal Relational Query Languages | relational algebra (full), tuple and domain relational calculus |
| 7 | Database Design and the E-R Model | entities, relationships, cardinalities, E-R → tables |
| 8 | Relational Database Design | functional dependencies, BCNF, 3NF, decomposition |

When you start a chapter, add rows here and create the notes from `Templates/`.

## Related
- [[00 Home]] · [[SQL Map]] · [[Revision.base|Revision dashboard]]
