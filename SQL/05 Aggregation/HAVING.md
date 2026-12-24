---
book: "6e §3.7.3"
chapter: 3
tags: [sql/aggregation]
aliases: [having, having clause, filter groups]
status: new
last_revised:
---
# HAVING

> [!tldr]
> `having P` filters **groups**, after `group by` has formed them. `where` filters **rows**, before grouping.
> `HAVING` may use aggregates (`having avg(salary) > 42000`). As in `select`, any attribute used in `having` **outside** an aggregate must be in `group by`.

## Book example: departments with average salary > 42,000
```sql
select dept_name, avg(salary) as avg_salary
from instructor
group by dept_name
having avg(salary) > 42000
order by dept_name;
```

**Result** · 6 rows

| dept_name | avg_salary |
|---|---|
| Biology | 72000.000000000000 |
| Comp. Sci. | 77333.333333333333 |
| Elec. Eng. | 80000.000000000000 |
| Finance | 85000.000000000000 |
| History | 61000.000000000000 |
| Physics | 91000.000000000000 |

Music (average 40,000) is gone.

## Order of evaluation (book §3.7.3)
1. `from`: form the (product of) relations
2. `where`: keep rows satisfying the predicate
3. `group by`: form groups (no `group by` means one group with every row)
4. `having`: keep groups satisfying the predicate
5. `select`: compute the output per group
(then `order by`). See [[SQL Logical Query Order]].

## WHERE and HAVING in one query
*Departments with at least 2 instructors earning over 70,000:*

```sql
select dept_name, count(*) as well_paid
from instructor
where salary > 70000          -- 1) filter ROWS first
group by dept_name
having count(*) >= 2          -- 2) then filter GROUPS
order by dept_name;
```

**Result** · 3 rows

| dept_name | well_paid |
|---|---|
| Comp. Sci. | 2 |
| Finance | 2 |
| Physics | 2 |

## Book example: sections with at least 2 students
*For each course section offered in 2009, the average total credits of its students, if the section had at least 2 students:*

```sql
select course_id, semester, year, sec_id, avg(tot_cred) as avg_tot_cred
from takes natural join student
where year = 2009
group by course_id, semester, year, sec_id
having count(ID) >= 2
order by course_id;
```

**Result** · 3 rows

| course_id | semester | year | sec_id | avg_tot_cred |
|---|---|---|---|---|
| CS-101 | Fall | 2009 | 1 | 65.0000000000000000 |
| CS-190 | Spring | 2009 | 2 | 43.0000000000000000 |
| CS-347 | Fall | 2009 | 1 | 67.0000000000000000 |

## Errors to recognise
An aggregate in `where`:
```sql
select dept_name, avg(salary)
from instructor
where avg(salary) > 42000
group by dept_name;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: aggregate functions are not allowed in WHERE
> ```

A non-grouped attribute in `having`:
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

## Quiz
> [!question]- When do you use `WHERE` vs `HAVING`?
> `WHERE` for conditions on **individual rows** (before grouping). `HAVING` for conditions on **groups**, usually involving aggregates.

> [!question]- Is `having salary > 50000` (with `group by dept_name`) valid?
> No. `salary` isn't grouped or aggregated. Either filter rows with `where salary > 50000` or use an aggregate such as `having min(salary) > 50000`.

## Related
- [[GROUP BY]] · [[Aggregate Functions]] · [[WHERE filters rows, HAVING filters groups]] · [[Subqueries in FROM]] (an alternative to HAVING)
