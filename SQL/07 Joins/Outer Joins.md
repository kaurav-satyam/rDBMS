---
book: "6e §4.1.2"
chapter: 4
tags: [sql/join]
aliases: [outer join, left join, left outer join, right join, right outer join, full join, full outer join, anti join]
status: new
last_revised:
---
# Outer Joins: LEFT, RIGHT, FULL

> [!tldr]
> An outer join is an inner join **plus the rows that found no partner**, padded with **NULL** for the other side's columns.
> - **left** outer: keeps every row of the **left** relation
> - **right** outer: keeps every row of the **right** relation
> - **full** outer: keeps every row of **both**
>
> `a left join b` ≡ `b right join a` (only the column order differs).

## Left outer join: book example
*Students who have taken no course:* join `student` with `takes` and keep the rows where the `takes` part is NULL.

```sql
select ID
from student natural left outer join takes
where course_id is null;
```

**Result** · 1 row

| id |
|---|
| 70557 |

Snow (70557) has no `takes` rows. With an inner join Snow would vanish; with a left outer join Snow stays, with NULLs. For the Physics students:

```sql
select ID, name, course_id, semester, year
from student natural left outer join takes
where dept_name = 'Physics'
order by ID;
```

**Result** · 5 rows

| id | name | course_id | semester | year |
|---|---|---|---|---|
| 44553 | Peltier | PHY-101 | Fall | 2009 |
| 45678 | Levy | CS-101 | Fall | 2009 |
| 45678 | Levy | CS-101 | Spring | 2010 |
| 45678 | Levy | CS-319 | Spring | 2010 |
| 70557 | Snow | null | null | null |

## Right outer join: same thing, mirrored
```sql
select ID, name, course_id, semester, year
from takes natural right outer join student
where dept_name = 'Physics'
order by ID;
```

**Result** · 5 rows

| id | name | course_id | semester | year |
|---|---|---|---|---|
| 44553 | Peltier | PHY-101 | Fall | 2009 |
| 45678 | Levy | CS-101 | Fall | 2009 |
| 45678 | Levy | CS-101 | Spring | 2010 |
| 45678 | Levy | CS-319 | Spring | 2010 |
| 70557 | Snow | null | null | null |

## Full outer join: book example
*All Comp. Sci. students with the Spring 2009 sections they took, **and** every Spring 2009 section even if no Comp. Sci. student took it:*

```sql
select ID, name, course_id, sec_id
from (select * from student where dept_name = 'Comp. Sci.') as cs
natural full outer join
     (select * from takes where semester = 'Spring' and year = 2009) as sp
order by ID;
```

**Result** · 5 rows

| id | name | course_id | sec_id |
|---|---|---|---|
| 00128 | Zhang | null | null |
| 12345 | Shankar | CS-190 | 2 |
| 54321 | Williams | CS-190 | 2 |
| 76543 | Brown | null | null |
| 76653 | null | EE-181 | 1 |

- Zhang and Brown: CS students with no Spring 2009 section (right side NULL).
- 76653 with `name` NULL: a Spring 2009 enrolment (EE-181) by a **non-CS** student (Aoi), so the student side is NULL.

## `on` vs `where` with outer joins
The book's example: putting the join condition in `where` instead of `on` **turns the outer join back into an inner join**:

```sql
select (select count(*)
        from student left outer join takes on student.ID = takes.ID)        as on_condition,
       (select count(*)
        from student left outer join takes on true
        where student.ID = takes.ID)                                         as where_condition;
```

**Result** · 1 row

| on_condition | where_condition |
|---|---|
| 23 | 22 |

The same thing happens with filters on the **right-hand** table. *Physics students and their Spring 2010 courses, including students with none:*

❌ Filter in `WHERE` (drops Peltier and Snow):
```sql
select name, course_id
from student left outer join takes on student.ID = takes.ID
where student.dept_name = 'Physics'
  and takes.semester = 'Spring' and takes.year = 2010;
```

**Result** · 2 rows

| name | course_id |
|---|---|
| Levy | CS-101 |
| Levy | CS-319 |

✅ Filter in `ON` (keeps them):
```sql
select name, course_id
from student left outer join takes
     on  student.ID = takes.ID
     and takes.semester = 'Spring' and takes.year = 2010
where student.dept_name = 'Physics'
order by name;
```

**Result** · 4 rows

| name | course_id |
|---|---|
| Levy | CS-101 |
| Levy | CS-319 |
| Peltier | null |
| Snow | null |

Why: `where` runs **after** the join and throws away the NULL-padded rows, because `takes.semester = 'Spring'` is UNKNOWN for them. Details: [[ON vs WHERE in outer joins]].

## Quiz
> [!question]- How do you find rows in A with no match in B using a join?
> `A left outer join B on … where B.<key> is null` (an *anti-join*). Alternative: `not exists`.

> [!question]- In the full-outer-join example, why does one row have `name` NULL?
> That row comes from a Spring 2009 `takes` row (Aoi, EE-181) with no matching **Comp. Sci.** student, so the student columns are padded with NULL.

> [!question]- Why does `… left join takes on … where takes.year = 2010` lose students with no courses?
> For those rows `takes.year` is NULL, so the condition is UNKNOWN and `WHERE` drops the row. Move the filter into `ON`.

## Related
- [[Joins]] · [[Joins at a Glance]] · [[ON vs WHERE in outer joins]] · [[Join Conditions - ON and USING]] · [[EXISTS and NOT EXISTS]]
