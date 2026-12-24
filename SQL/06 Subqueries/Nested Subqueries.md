---
book: "6e §3.8"
chapter: 3
tags: [sql/subquery, hub]
aliases: [subquery, nested query, inner query, subqueries]
status: new
last_revised:
---
# Nested Subqueries (hub)

> [!tldr]
> A **subquery** is a `select-from-where` expression **inside** another query. Where it appears decides what it must return:
>
> | Where | Returns | Used with | Note |
> |---|---|---|---|
> | `WHERE` / `HAVING` | a **set** of values | `in`, `not in`, `some`, `all`, `exists`, `unique` | [[IN and NOT IN]], [[SOME, ANY and ALL]], [[EXISTS and NOT EXISTS]], [[UNIQUE Predicate]] |
> | `FROM` | a **relation** (named with `as`) | treated like a table | [[Subqueries in FROM]] |
> | `WITH` | a named temporary relation | used by the main query | [[WITH Clause]] |
> | `SELECT` / `WHERE` / `HAVING` as a value | **one row, one column** | `=`, `<`, arithmetic… | [[Scalar Subqueries]] |
>
> A subquery that refers to a column of the **outer** query is **correlated** ([[Correlated Subqueries]]).

## What subqueries are used for (book §3.8)
1. **Set membership**: is a value in the subquery's result? → `in`
2. **Set comparison**: compare with some or all of a set → `> some`, `>= all`
3. **Test for empty relations**: does the subquery return anything? → `exists`
4. **Test for duplicates** → `unique`
5. **Derived relations** → subqueries in `from`, the `with` clause
6. **Single values** → scalar subqueries

## Same question, several ways
*Courses offered in both Fall 2009 and Spring 2010:*

| Technique | Note |
|---|---|
| `intersect` | [[Set Operations]] |
| `in (subquery)` | [[IN and NOT IN]] |
| `exists (correlated subquery)` | [[EXISTS and NOT EXISTS]] |
| join of `section` with itself | [[Rename with AS]] |

All give **CS-101**. Knowing several forms helps you read other people's SQL and pick the clearest one.

## Quiz
> [!question]- What must a subquery in `FROM` have in the SQL standard (and in older PostgreSQL)?
> An **alias**: `(select …) as name` ([[Subquery in FROM needs an alias]]).

> [!question]- What's a correlated subquery?
> A subquery that uses an attribute of the outer query. Conceptually it's re-evaluated for each outer row.

## Related
- [[Predicates]] · [[Correlated Subqueries]] · [[Ch 3 SQL Exercises]]
