---
book: "6e §3.8.3"
chapter: 3
tags: [sql/subquery, sql/predicate]
aliases: [exists, not exists, test for empty relations, relational division, for all, contains]
status: new
last_revised:
---
# EXISTS and NOT EXISTS (Test for Empty Relations)

> [!tldr]
> - `exists (subquery)`: TRUE if the subquery returns **at least one row**; `not exists`: TRUE if it returns **none**.
> - It only checks *whether* rows exist, so the select list doesn't matter (`select *` is the convention).
> - Usually **correlated**: the subquery refers to the outer row ([[Correlated Subqueries]]).
> - **"For all" / "contains"** queries: `not exists (B except A)` means **A ⊇ B** (A contains B).

## Book example: courses in Fall 2009 and Spring 2010
```sql
select course_id
from section as S
where semester = 'Fall' and year = 2009
  and exists (select *
              from section as T
              where semester = 'Spring' and year = 2010
                and S.course_id = T.course_id);
```

**Result** · 1 row

| course_id |
|---|
| CS-101 |

For each Fall 2009 section `S`, the subquery looks for a Spring 2010 section `T` of the same course. `S.course_id` comes from the **outer** query: that's the correlation.

## NOT EXISTS is NULL-safe
Unlike `NOT IN`, `NOT EXISTS` gives the right answer even when NULLs are around. Comparison with the `NOT IN` trap:

```sql
begin;
insert into advisor values ('70557', null);

select name
from instructor as I
where not exists (select * from advisor as A where A.i_ID = I.ID)
order by name;
rollback;
```

**Result** · 6 rows

| name |
|---|
| Brandt |
| Califieri |
| El Said |
| Gold |
| Mozart |
| Wu |

## "For all" queries (relational division)
Book example: *students who have taken **all** courses offered by the Biology department.*
Idea: student S qualifies if **(Biology courses) except (courses S took)** is empty.

```sql
select S.ID, S.name
from student as S
where not exists ((select course_id
                   from course
                   where dept_name = 'Biology')
                  except
                  (select T.course_id
                   from takes as T
                   where S.ID = T.ID));
```

**Result** · 0 rows (empty)

| id | name |
|---|---|

Nobody qualifies: Tanaka took BIO-101 and BIO-301 but not BIO-399. Physics has just one course, PHY-101:

```sql
select S.ID, S.name
from student as S
where not exists ((select course_id
                   from course
                   where dept_name = 'Physics')
                  except
                  (select T.course_id
                   from takes as T
                   where S.ID = T.ID));
```

**Result** · 1 row

| id | name |
|---|---|
| 44553 | Peltier |

> [!tip] Reading `not exists (B except A)`
> "There is **no** element of B that is missing from A" = "A contains all of B". That's how SQL expresses ∀ ("for all"), which it has no keyword for.

## Scoping rule
A subquery can use names defined in its **own** `from` or in **any enclosing** query. If the same name appears at several levels, the **innermost** definition wins (like local variables in programming).

## Quiz
> [!question]- What does `exists` test?
> Whether the subquery result is **non-empty**.

> [!question]- How do you express "students who took every Biology course" in SQL?
> `not exists ((select course_id from course where dept_name = 'Biology') except (select course_id from takes where takes.ID = S.ID))`.

> [!question]- Why prefer `not exists` over `not in` for anti-joins?
> `not in` returns nothing if the subquery contains a NULL; `not exists` isn't affected.

## Related
- [[Correlated Subqueries]] · [[IN and NOT IN]] · [[Set Operations]] · [[NOT IN with a NULL returns nothing]]
