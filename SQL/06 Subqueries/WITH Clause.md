---
book: "6e §3.8.6"
chapter: 3
tags: [sql/subquery]
aliases: [with, with clause, CTE, common table expression, temporary relation]
status: new
last_revised:
---
# WITH Clause (Common Table Expression)

> [!tldr]
> `with name (cols) as (query) select …` defines a **temporary relation** that exists **only for this query**.
> It makes complex queries readable (read top to bottom), and a `with` relation can be **used several times**. Several definitions are separated by commas; later ones can use earlier ones.

## Book example: department with the maximum budget
```sql
with max_budget (value) as
    (select max(budget) from department)
select budget, dept_name
from department, max_budget
where department.budget = max_budget.value;
```

**Result** · 1 row

| budget | dept_name |
|---|---|
| 120000.00 | Finance |

## Book example: several temporary relations
*Departments whose total salary is at least the average of all departments' total salaries:*

```sql
with dept_total (dept_name, value) as
        (select dept_name, sum(salary)
         from instructor
         group by dept_name),
     dept_total_avg (value) as
        (select avg(value)
         from dept_total)
select dept_name
from dept_total, dept_total_avg
where dept_total.value >= dept_total_avg.value
order by dept_name;
```

**Result** · 3 rows

| dept_name |
|---|
| Comp. Sci. |
| Finance |
| Physics |

`dept_total` is used **twice**: once by `dept_total_avg`, and once by the main query. With `from` subqueries you'd have to write it out twice.

## WITH vs subquery in FROM
| | `WITH` | `FROM (subquery)` |
|---|---|---|
| Readability | definitions first, then the main query | nested inside the query |
| Reuse | define once, use many times | repeat the text |
| Scope | the whole statement | that `from` only |

> [!tip] Where this continues
> `with recursive` (transitive closure, e.g. all prerequisites of a course) is Ch 5 (§5.4). Your `prereq` table is the book's example.

## Quiz
> [!question]- How long does a `with` relation exist?
> Only while the statement that defines it runs.

> [!question]- Can one `with` definition use another?
> Yes, if it comes later in the list (e.g. `dept_total_avg` uses `dept_total`).

## Related
- [[Subqueries in FROM]] · [[Views]] (a permanent, named query) · [[Nested Subqueries]]
