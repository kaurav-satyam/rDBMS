---
book: "6e §3.7.2"
chapter: 3
tags: [sql/aggregation, pg-differs]
aliases: [group by, grouping, aggregation with grouping]
status: new
last_revised:
---
# GROUP BY

> [!tldr]
> `group by A1, …, Ak` splits the rows into **groups** with equal values on those attributes; aggregates are then computed **per group**, giving **one output row per group**.
> **Rule:** every attribute in `select` that is **not inside an aggregate** must appear in `group by`.

## One group per department
```sql
select dept_name, avg(salary) as avg_salary
from instructor
group by dept_name
order by dept_name;
```

**Result** · 7 rows

| dept_name | avg_salary |
|---|---|
| Biology | 72000.000000000000 |
| Comp. Sci. | 77333.333333333333 |
| Elec. Eng. | 80000.000000000000 |
| Finance | 85000.000000000000 |
| History | 61000.000000000000 |
| Music | 40000.000000000000 |
| Physics | 91000.000000000000 |

Conceptually: take all `instructor` rows, sort them into 7 piles by `dept_name`, and compute `avg(salary)` for each pile.

## Book example: join + where + group by
*Number of instructors in each department who teach a course in Spring 2010*. `distinct` stops Katz (two sections) from being counted twice:

```sql
select dept_name, count(distinct ID) as instr_count
from instructor natural join teaches
where semester = 'Spring' and year = 2010
group by dept_name
order by dept_name;
```

**Result** · 4 rows

| dept_name | instr_count |
|---|---|
| Comp. Sci. | 3 |
| Finance | 1 |
| History | 1 |
| Music | 1 |

Departments with **no** such instructor (Biology, Physics…) don't appear: their rows were removed by `WHERE` *before* grouping.

## The rule, and the error you get
```sql
select dept_name, ID, avg(salary)
from instructor
group by dept_name;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: column "instructor.id" must appear in the GROUP BY clause or be used in an aggregate function
> ```

Each group (department) has *several* IDs. Which one should the row show? SQL refuses to guess. Either group by it too, or aggregate it:

```sql
select dept_name, count(*) as instructors, max(salary) as top_salary
from instructor
group by dept_name
order by dept_name;
```

**Result** · 7 rows

| dept_name | instructors | top_salary |
|---|---|---|
| Biology | 1 | 72000.00 |
| Comp. Sci. | 3 | 92000.00 |
| Elec. Eng. | 1 | 80000.00 |
| Finance | 2 | 90000.00 |
| History | 2 | 62000.00 |
| Music | 1 | 40000.00 |
| Physics | 2 | 95000.00 |

> [!info] Book vs PostgreSQL: grouping by a primary key
> The book's rule is the strict standard. PostgreSQL also recognises **functional dependency on a primary key**: if you `group by` a table's **primary key**, you may select that table's other columns without listing them, because each key value has only one building and one budget.
>
> ```sql
> select d.dept_name, d.building, d.budget, count(*) as instructors
> from department as d
> join instructor as i on i.dept_name = d.dept_name
> group by d.dept_name            -- PostgreSQL: grouping by the PRIMARY KEY is enough
> order by d.dept_name;
> ```
>
> **Result** · 7 rows
>
> | dept_name | building | budget | instructors |
> |---|---|---|---|
> | Biology | Watson | 90000.00 | 1 |
> | Comp. Sci. | Taylor | 100000.00 | 3 |
> | Elec. Eng. | Taylor | 85000.00 | 1 |
> | Finance | Painter | 120000.00 | 2 |
> | History | Painter | 50000.00 | 2 |
> | Music | Packard | 80000.00 | 1 |
> | Physics | Watson | 70000.00 | 2 |
>
> This only works for the PK of a table in `from`, not for arbitrary columns. The book's strict version (`group by d.dept_name, d.building, d.budget`) works everywhere.

## NULL forms its own group
```sql
select grade, count(*) as n
from takes
group by grade
order by grade;
```

**Result** · 10 rows

| grade | n |
|---|---|
| A | 7 |
| A- | 3 |
| B | 3 |
| B+ | 2 |
| B- | 1 |
| C | 2 |
| C+ | 1 |
| C- | 1 |
| F | 1 |
| null | 1 |

## Quiz
> [!question]- Why is `select dept_name, ID, avg(salary) from instructor group by dept_name` an error?
> `ID` is neither grouped nor aggregated, and each department group has several IDs, so there's no single value to show.

> [!question]- In the Spring 2010 query, why doesn't Physics appear with count 0?
> `WHERE` removed all rows outside Spring 2010 *before* grouping, so Physics has no rows and therefore no group. Use an outer join to show zeros ([[Ch 4 SQL Exercises]]).

> [!question]- How are NULL values of the grouping attribute grouped?
> All NULLs go into **one** group.

## Related
- [[Aggregate Functions]] · [[HAVING]] · [[Non-aggregated columns must be in GROUP BY]] · [[WHERE filters rows, HAVING filters groups]] · [[SQL Logical Query Order]]
