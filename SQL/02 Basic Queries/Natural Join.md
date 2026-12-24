---
book: "6e §3.3.3"
chapter: 3
tags: [sql/join]
aliases: [natural join, join using]
status: new
last_revised:
---
# Natural Join

> [!tldr]
> `r1 natural join r2` pairs tuples that have **equal values on ALL attributes with the same name**, and lists each common attribute **once**.
> ⚠️ "All same-named attributes" is the trap: chaining natural joins can silently match extra columns you didn't intend. Use **`join … using (cols)`** to name the columns explicitly.

## Book example
`instructor` and `teaches` share only `ID`, so this is the same as the [[Queries on Multiple Relations|where-clause version]]:

```sql
select name, course_id
from instructor natural join teaches;
```

**Result** · 15 rows

| name | course_id |
|---|---|
| Srinivasan | CS-101 |
| Srinivasan | CS-315 |
| Srinivasan | CS-347 |
| Wu | FIN-201 |
| Mozart | MU-199 |
| Einstein | PHY-101 |
| El Said | HIS-351 |
| Katz | CS-101 |
| Katz | CS-319 |
| Crick | BIO-101 |
| Crick | BIO-301 |
| Brandt | CS-190 |
| Brandt | CS-190 |
| Brandt | CS-319 |
| Kim | EE-181 |

## The trap (book §3.3.3)
**Goal:** list instructor names with the *titles* of the courses they teach.

```sql
select name, title
from instructor natural join teaches natural join course;   -- ❌
```
`instructor ⋈ teaches` has a `dept_name` column (from instructor), and `course` **also** has `dept_name`. So the second natural join matches on `course_id` **and** `dept_name`. That silently drops every instructor who teaches a course **outside their own department**.

In the sample data, everyone happens to teach within their own department, so the bug is invisible. Let's make Einstein (Physics) teach CS-101:

```sql
begin;
-- pretend Einstein (Physics) also teaches a Comp. Sci. course
insert into teaches values ('22222', 'CS-101', '1', 'Fall', 2009);

select name, title
from instructor natural join teaches natural join course
where name = 'Einstein';
rollback;
```

**Result** · 1 row

| name | title |
|---|---|
| Einstein | Physical Principles |

"Intro. to Computer Science" is missing! The correct version joins `course` only on `course_id`:

```sql
begin;
insert into teaches values ('22222', 'CS-101', '1', 'Fall', 2009);

select name, title
from (instructor natural join teaches) join course using (course_id)
where name = 'Einstein';
rollback;
```

**Result** · 2 rows

| name | title |
|---|---|
| Einstein | Physical Principles |
| Einstein | Intro. to Computer Science |

Other correct forms from the book:
```sql
-- natural join + where
select name, title
from instructor natural join teaches, course
where teaches.course_id = course.course_id;
```

## `join … using`
`r1 join r2 using (A1, A2)` is a natural join restricted to the listed columns. It's safer because adding a column later can't change the result.

## Quiz
> [!question]- On which attributes does `instructor natural join teaches natural join course` match the course?
> On **both** `course_id` and `dept_name`, because both appear in the left result and in `course`. That's why it loses rows.

> [!question]- How do you join `course` on `course_id` only?
> `… join course using (course_id)`, or `… join course on teaches.course_id = course.course_id`.

## Related
- [[NATURAL JOIN matches every same-named column]] (rule) · [[Join Conditions - ON and USING]] · [[Joins]] · [[Relational Operations]]
