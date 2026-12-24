---
book: "6e §2.1"
chapter: 2
tags: [concept/relational-model]
aliases: [tuple, relation, attribute, row, table, column, relation instance, n-tuple]
status: new
last_revised:
---
# Tuple, Relation, and Attribute

> [!tldr]
> | Relational model | SQL / everyday word | Example |
> |---|---|---|
> | **Relation** | table | `instructor` |
> | **Tuple** | row (record) | `(22222, Einstein, Physics, 95000)` |
> | **Attribute** | column | `salary` |
> | **Relation instance** | the rows in the table right now | the 12 rows below |
>
> Mathematically, a relation is a **set** of tuples. So: **no duplicate tuples, and tuple order doesn't matter.**

## The `instructor` relation
```sql
select * from instructor;
```

**Result** · 12 rows

| id | name | dept_name | salary |
|---|---|---|---|
| 10101 | Srinivasan | Comp. Sci. | 65000.00 |
| 12121 | Wu | Finance | 90000.00 |
| 15151 | Mozart | Music | 40000.00 |
| 22222 | Einstein | Physics | 95000.00 |
| 32343 | El Said | History | 60000.00 |
| 33456 | Gold | Physics | 87000.00 |
| 45565 | Katz | Comp. Sci. | 75000.00 |
| 58583 | Califieri | History | 62000.00 |
| 76543 | Singh | Finance | 80000.00 |
| 76766 | Crick | Biology | 72000.00 |
| 83821 | Brandt | Comp. Sci. | 92000.00 |
| 98345 | Kim | Elec. Eng. | 80000.00 |

- Each row is a **tuple**; the whole table is a **relation**; `ID`, `name`, `dept_name`, `salary` are its **attributes**.
- This relation has 4 attributes, so each tuple is a **4-tuple**. In general, a relation with *n* attributes holds *n*-tuples.
- A tuple variable *t* stands for one tuple, e.g. $t = (22222,\ \text{Einstein},\ \text{Physics},\ 95000)$.

## Why "relation"?
In mathematics, a relation over sets $D_1, D_2, \dots, D_n$ is a subset of the Cartesian product $D_1 \times D_2 \times \dots \times D_n$.
A table of rows built from values of each column's domain is exactly that, hence the name. Codd chose the mathematical term on purpose ([[History of Database Systems]]).

## Set vs SQL table
> [!warning] Book theory vs real SQL
> - **Relational model**: a relation is a *set*, so duplicates are impossible and order is meaningless.
> - **SQL**: a table (and especially a query result) is a **multiset** (bag), so duplicates *can* appear unless a key or `DISTINCT` prevents them. Example: `select dept_name from instructor` lists "Comp. Sci." three times ([[SELECT FROM WHERE]]).
> - Without `ORDER BY` you get the rows in whatever order the DBMS finds convenient. Never rely on it ([[ORDER BY]]).

## Quiz
> [!question]- What is the relational-model term for a row? For a column? For a table?
> Tuple; attribute; relation.

> [!question]- Why can't a relation contain two identical tuples, while an SQL query result can?
> A relation is a mathematical **set**. SQL works with **multisets**, and duplicates are only removed with `DISTINCT`, set operations, or key constraints on stored tables.

> [!question]- Does the order of tuples in a relation matter?
> No. A relation is a set, which has no order.

## Related
- [[Domain and Atomicity]] · [[Relation Schema and Relation Instance]] · [[Keys]] · [[Relational Operations]]
