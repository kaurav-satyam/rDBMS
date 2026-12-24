---
tags: [map]
aliases: [sql map, how do i, task index, sql index]
---
# 🧭 SQL Map: "How do I…?"

> [!tldr]
> Find the SQL feature from **what you want to do**. For the book's order, use [[Book Map]].

## Read data
| I want to… | Use | Note |
|---|---|---|
| choose columns, compute values | `select expr as name` | [[SELECT FROM WHERE]] · [[Rename with AS]] |
| remove duplicate rows | `select distinct` | [[SELECT FROM WHERE]] |
| filter rows | `where` + predicates | [[Predicates]] |
| match a text pattern | `like '%x_'`, `ilike` | [[String Operations and LIKE]] |
| test a range | `between a and b` | [[BETWEEN and Row Comparison]] |
| find / exclude missing values | `is null` / `is not null` | [[NULL Values]] · [[Never compare with = NULL]] |
| replace NULL with a value | `coalesce(x, v)` | [[NULL Values]] |
| sort | `order by … desc, …` | [[ORDER BY]] |
| label or bucket values | `case when … then … end` | [[CASE Expression]] |

## Combine tables
| I want to… | Use | Note |
|---|---|---|
| match rows from two tables | `join … on` / `using` | [[Join Conditions - ON and USING]] |
| keep rows with **no** match | `left/right/full outer join` | [[Outer Joins]] · [[Joins at a Glance]] |
| rows in A with no match in B | `left join … where B.key is null` or `not exists` | [[Outer Joins]] · [[EXISTS and NOT EXISTS]] |
| compare rows of the same table | self-join with aliases | [[Rename with AS]] |
| stack results of two queries | `union [all]` | [[Set Operations]] |
| rows in both / only in the first | `intersect` / `except` | [[Set Operations]] |

## Summarise
| I want to… | Use | Note |
|---|---|---|
| count / sum / average / min / max | aggregate functions | [[Aggregate Functions]] |
| one result per group | `group by` | [[GROUP BY]] |
| filter groups | `having` | [[HAVING]] · [[WHERE filters rows, HAVING filters groups]] |
| count including zeros | `left join` + `count(col)` | [[COUNT - rows vs values vs distinct values]] |
| "is every … true?" | `every` / `bool_and` | [[Aggregation with NULL and Boolean Values]] |

## Use one query inside another
| I want to… | Use | Note |
|---|---|---|
| "value is in that list" | `in (subquery)` | [[IN and NOT IN]] |
| compare with some / all values | `> some`, `>= all` | [[SOME, ANY and ALL]] |
| "a related row exists / doesn't" | `exists` / `not exists` | [[EXISTS and NOT EXISTS]] |
| "for all" / "contains every" | `not exists (B except A)` | [[EXISTS and NOT EXISTS]] |
| compare with an aggregate | scalar subquery | [[Scalar Subqueries]] |
| aggregate an aggregate | subquery in `from` | [[Subqueries in FROM]] |
| name intermediate results | `with … as` | [[WITH Clause]] |
| refer to the outer row | correlated subquery | [[Correlated Subqueries]] |

## Change data
| I want to… | Use | Note |
|---|---|---|
| add rows | `insert … values` / `insert … select` | [[INSERT]] |
| change values | `update … set` | [[UPDATE]] · [[Order of UPDATE statements matters]] |
| remove rows | `delete from … where` | [[DELETE]] · [[DROP TABLE vs DELETE FROM vs TRUNCATE]] |
| try changes safely | `begin; … rollback;` | [[Transactions]] |

## Define and protect data
| I want to… | Use | Note |
|---|---|---|
| create a table | `create table` | [[CREATE TABLE]] · [[SQL Basic Types]] |
| change a table | `alter table` | [[ALTER TABLE and DROP TABLE]] |
| forbid NULL / duplicates | `not null` / `unique` / `primary key` | [[NOT NULL Constraint]] · [[UNIQUE Constraint]] · [[Keys]] |
| restrict values | `check (…)` / domains | [[CHECK Constraint]] · [[User-Defined Types and Domains]] |
| link tables safely | `foreign key … on delete …` | [[FOREIGN KEY Constraint]] |
| allow temporary violations | `deferrable initially deferred` | [[Deferred Constraint Checking]] |
| set a value automatically | `default` | [[Default Values]] |
| store dates and times | `date`, `timestamp`, `interval` | [[Date and Time Types]] |
| speed up lookups | `create index` | [[Index Creation]] |
| save a query as a table-like object | `create view` / materialized view | [[Views]] · [[Materialized Views]] |
| control who can do what | `grant`, `revoke`, roles | [[Authorization]] · [[GRANT and REVOKE]] · [[Roles]] |

## Something went wrong: what does this error mean?
| Error message (PostgreSQL) | Note |
|---|---|
| *column "x" must appear in the GROUP BY clause…* | [[Non-aggregated columns must be in GROUP BY]] |
| *aggregate functions are not allowed in WHERE* | [[WHERE filters rows, HAVING filters groups]] |
| *column "alias" does not exist* | [[SELECT aliases are not visible in WHERE]] |
| *column reference "id" is ambiguous* | [[Queries on Multiple Relations]] |
| *more than one row returned by a subquery used as an expression* | [[Scalar subquery must return at most one row]] |
| *duplicate key value violates unique constraint* | [[Keys]] · [[UNIQUE Constraint]] |
| *violates foreign key constraint* | [[FOREIGN KEY Constraint]] |
| *violates check constraint* | [[CHECK Constraint]] |
| *null value in column … violates not-null constraint* | [[NOT NULL Constraint]] |
| *there is no unique constraint matching given keys for referenced table* | [[A foreign key must reference a key]] |
| *current transaction is aborted, commands ignored…* | [[An error aborts the whole transaction (PostgreSQL)]] |
| *permission denied for table x* | [[GRANT and REVOKE]] |
| *cannot insert into view* | [[Updatable Views]] |
| *UNIQUE predicate / CREATE ASSERTION is not yet implemented* | [[UNIQUE Predicate]] · [[Assertions]] |
| Query returns **no rows** but should | [[NOT IN with a NULL returns nothing]] · [[Never compare with = NULL]] · [[ON vs WHERE in outer joins]] |

## Related
- [[00 Home]] · [[Book Map]] · [[SQL Syntax Quick Reference]] · [[SQL Logical Query Order]]
