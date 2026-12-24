---
book: "6e §3.7.2–3.7.3"
chapter: 3
tags: [rule, sql/aggregation, pg-differs]
aliases: [group by rule, must appear in the GROUP BY clause]
status: new
last_revised:
---
# Non-aggregated columns must be in GROUP BY

> [!important] Rule
> In a query with `group by`, every attribute in **`select`** or **`having`** that is **not inside an aggregate** (`avg`, `min`, `max`, `sum`, `count`) must appear in the **`group by`** clause.

## ❌ Wrong: `ID` is neither grouped nor aggregated
```sql
select dept_name, ID, avg(salary)
from instructor
group by dept_name;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: column "instructor.id" must appear in the GROUP BY clause or be used in an aggregate function
> ```

## ❌ Wrong: the same rule applies to `having`
```sql
select dept_name, avg(salary)
from instructor
group by dept_name
having salary > 50000;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: column "instructor.salary" must appear in the GROUP BY clause or be used in an aggregate function
> ```

## ✅ Right: group it, or aggregate it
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

## Why
After grouping, each output row represents a **whole group**. A department group has *several* IDs and salaries, so SQL can't know which single value to show. Aggregates turn many values into one, and grouping columns already have one value per group.

> [!info] PostgreSQL exception
> If you group by a table's **primary key**, PostgreSQL allows that table's other columns too (functional dependency): see [[GROUP BY]] (callout "Book vs PostgreSQL"). The book's strict rule is the portable one.

## Related
- [[GROUP BY]] · [[HAVING]] · [[WHERE filters rows, HAVING filters groups]]
