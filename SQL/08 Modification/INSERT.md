---
book: "6e §3.9.2"
chapter: 3
tags: [sql/dml]
aliases: [insert, insert into, insert values, insert select, insertion]
status: new
last_revised:
---
# INSERT

> [!tldr]
> ```sql
> insert into r values (v1, v2, …);                 -- values in the table's column order
> insert into r (A2, A1, …) values (v2, v1, …);     -- name the columns: any order, missing ones get NULL/default
> insert into r select …;                           -- insert a query's result
> ```
> With `insert … select`, the **select is evaluated completely before anything is inserted**.

## The three forms
```sql
begin;
insert into course
    values ('CS-437', 'Database Systems', 'Comp. Sci.', 4);
insert into course (title, course_id, credits, dept_name)
    values ('Database Systems II', 'CS-438', 4, 'Comp. Sci.');
insert into course (course_id, title)
    values ('CS-999', 'Mystery Course');          -- unlisted columns get NULL
select * from course where course_id in ('CS-437', 'CS-438', 'CS-999');
rollback;
```

**Result** · 3 rows

| course_id | title | dept_name | credits |
|---|---|---|---|
| CS-437 | Database Systems | Comp. Sci. | 4 |
| CS-438 | Database Systems II | Comp. Sci. | 4 |
| CS-999 | Mystery Course | null | null |

`CS-999` gets `dept_name` and `credits` = NULL because those columns weren't listed (a column with a `default` would get the default; see [[Default Values]]).

## Insert the result of a query
Book idea: make every Music student with enough credits an instructor in Music.

```sql
begin;
insert into instructor
    select ID, name, dept_name, 30000
    from student
    where dept_name = 'Music' and tot_cred > 30;
select * from instructor where dept_name = 'Music';
rollback;
```

**Result** · 2 rows

| id | name | dept_name | salary |
|---|---|---|---|
| 15151 | Mozart | Music | 40000.00 |
| 55739 | Sanchez | Music | 30000.00 |

> [!warning] The lab enforces the book's constraints
> The book's version uses a salary of 18,000. But the University DDL has `check (salary > 29000)`, so that would fail:
>
> ```sql
> insert into instructor values ('55739', 'Sanchez', 'Music', 18000);
> ```
>
>> [!failure] PostgreSQL error
>> ```text
>> ERROR: new row for relation "instructor" violates check constraint "instructor_salary_check"
>> DETAIL: Failing row contains (55739, Sanchez, Music, 18000.00).
>> ```
>
> (The book's exact query inserts no rows from the small dataset, since no Music student has more than 144 credits, so the error never shows. A nice example of a constraint you only notice when data reaches it.)

## The select runs before the insert
`insert into student select * from student` could loop forever if newly inserted rows were read again. SQL evaluates the `select` first. On a table without a primary key:

```sql
begin;
create temp table r (x int);
insert into r values (1), (2);
insert into r select * from r;     -- the SELECT is evaluated fully BEFORE inserting
select * from r;
rollback;
```

**Result** · 4 rows

| x |
|---|
| 1 |
| 2 |
| 1 |
| 2 |

Exactly one copy of each row is added. (On `student` itself it fails anyway: every copied row would duplicate a primary key.)

## Quiz
> [!question]- What happens to columns not listed in `insert into r (A1, A2) values (…)`?
> They get their **default**, or **NULL** if there's no default (an error if they're `not null` without a default).

> [!question]- Why doesn't `insert into r select * from r` loop forever?
> The `select` is fully evaluated before any rows are inserted.

## Related
- [[DELETE]] · [[UPDATE]] · [[CREATE TABLE]] · [[CHECK Constraint]] · [[Default Values]]
