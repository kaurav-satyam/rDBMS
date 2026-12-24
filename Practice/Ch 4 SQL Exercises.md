---
book: "6e Ch 4"
chapter: 4
tags: [practice]
aliases: [chapter 4 exercises, intermediate sql exercises]
status: new
last_revised:
---
# Ch 4 SQL Exercises (University schema)

> [!tldr] How to use this
> Same as [[Ch 3 SQL Exercises]]: write it, run it, then compare. Every solution was run on the lab; changes are rolled back.

## Joins (§4.1)
**1.** ⭐ Every instructor with the number of sections they taught, **including 0**.
> [!example]- Solution (outer join)
> ```sql
> select I.ID, I.name, count(T.course_id) as sections_taught
> from instructor as I left outer join teaches as T on I.ID = T.ID
> group by I.ID, I.name
> order by I.ID;
> ```
>
> **Result** · 12 rows
>
> | id | name | sections_taught |
> |---|---|---|
> | 10101 | Srinivasan | 3 |
> | 12121 | Wu | 1 |
> | 15151 | Mozart | 1 |
> | 22222 | Einstein | 1 |
> | 32343 | El Said | 1 |
> | 33456 | Gold | 0 |
> | 45565 | Katz | 2 |
> | 58583 | Califieri | 0 |
> | 76543 | Singh | 0 |
> | 76766 | Crick | 2 |
> | 83821 | Brandt | 3 |
> | 98345 | Kim | 1 |
>
> Note `count(T.course_id)`, not `count(*)`: see [[COUNT - rows vs values vs distinct values]].

**2.** Same as 1, **without** an outer join.
> [!example]- Solution (scalar subquery)
> ```sql
> select ID, name,
>        (select count(*) from teaches as T where T.ID = I.ID) as sections_taught
> from instructor as I
> order by ID;
> ```
>
> **Result** · 12 rows
>
> | id | name | sections_taught |
> |---|---|---|
> | 10101 | Srinivasan | 3 |
> | 12121 | Wu | 1 |
> | 15151 | Mozart | 1 |
> | 22222 | Einstein | 1 |
> | 32343 | El Said | 1 |
> | 33456 | Gold | 0 |
> | 45565 | Katz | 2 |
> | 58583 | Califieri | 0 |
> | 76543 | Singh | 0 |
> | 76766 | Crick | 2 |
> | 83821 | Brandt | 3 |
> | 98345 | Kim | 1 |

**3.** ⭐ Every student with their advisor's name; show "(none)" if they have no advisor.
> [!example]- Solution
> ```sql
> select S.ID, S.name as student, coalesce(I.name, '(none)') as advisor
> from student as S
>      left outer join advisor as A on A.s_ID = S.ID
>      left outer join instructor as I on I.ID = A.i_ID
> order by S.ID;
> ```
>
> **Result** · 13 rows
>
> | id | student | advisor |
> |---|---|---|
> | 00128 | Zhang | Katz |
> | 12345 | Shankar | Srinivasan |
> | 19991 | Brandt | (none) |
> | 23121 | Chavez | Singh |
> | 44553 | Peltier | Einstein |
> | 45678 | Levy | Einstein |
> | 54321 | Williams | (none) |
> | 55739 | Sanchez | (none) |
> | 70557 | Snow | (none) |
> | 76543 | Brown | Katz |
> | 76653 | Aoi | Kim |
> | 98765 | Bourikas | Kim |
> | 98988 | Tanaka | Crick |

**4.** Courses that have never been offered, using an outer join.
> [!example]- Solution
> ```sql
> select C.course_id, C.title
> from course as C left outer join section as S on C.course_id = S.course_id
> where S.course_id is null;
> ```
>
> **Result** · 1 row
>
> | course_id | title |
> |---|---|
> | BIO-399 | Computational Biology |

**5.** Every department with its number of instructors, including departments with none.
> [!example]- Solution
> ```sql
> select D.dept_name, count(I.ID) as instructors
> from department as D left outer join instructor as I on D.dept_name = I.dept_name
> group by D.dept_name
> order by D.dept_name;
> ```
>
> **Result** · 7 rows
>
> | dept_name | instructors |
> |---|---|
> | Biology | 1 |
> | Comp. Sci. | 3 |
> | Elec. Eng. | 1 |
> | Finance | 2 |
> | History | 2 |
> | Music | 1 |
> | Physics | 2 |

**6.** For each Spring 2010 section, how many times per week it meets (join `section` with `time_slot`, which works even though there's no foreign key).
> [!example]- Solution
> ```sql
> select S.course_id, S.sec_id, S.semester, S.year, S.time_slot_id,
>        count(T.day) as meetings_per_week
> from section as S left outer join time_slot as T on S.time_slot_id = T.time_slot_id
> where S.semester = 'Spring' and S.year = 2010
> group by S.course_id, S.sec_id, S.semester, S.year, S.time_slot_id
> order by S.course_id, S.sec_id;
> ```
>
> **Result** · 7 rows
>
> | course_id | sec_id | semester | year | time_slot_id | meetings_per_week |
> |---|---|---|---|---|---|
> | CS-101 | 1 | Spring | 2010 | F | 2 |
> | CS-315 | 1 | Spring | 2010 | D | 3 |
> | CS-319 | 1 | Spring | 2010 | B | 3 |
> | CS-319 | 2 | Spring | 2010 | C | 3 |
> | FIN-201 | 1 | Spring | 2010 | B | 3 |
> | HIS-351 | 1 | Spring | 2010 | C | 3 |
> | MU-199 | 1 | Spring | 2010 | D | 3 |

**7.** ⭐ Physics students with their Spring 2010 courses, including students who took none that term.
> [!example]- Solution
> ```sql
> select name, course_id
> from student left outer join takes
>      on  student.ID = takes.ID
>      and takes.semester = 'Spring' and takes.year = 2010
> where student.dept_name = 'Physics'
> order by name;
> ```
>
> **Result** · 4 rows
>
> | name | course_id |
> |---|---|
> | Levy | CS-101 |
> | Levy | CS-319 |
> | Peltier | null |
> | Snow | null |
>
> The filter on `takes` must be in `ON` ([[ON vs WHERE in outer joins]]).

## Views (§4.2)
**8.** Create a view `student_summary(ID, name, dept_name, building, tot_cred)` and use it to list students with ≥ 100 credits.
> [!example]- Solution
> ```sql
> begin;
> create view student_summary as
>     select S.ID, S.name, S.dept_name, D.building, S.tot_cred
>     from student as S join department as D on S.dept_name = D.dept_name;
> select name, building, tot_cred
> from student_summary
> where tot_cred >= 100
> order by tot_cred desc;
> rollback;
> ```
>
> **Result** · 3 rows
>
> | name | building | tot_cred |
> |---|---|---|
> | Tanaka | Watson | 120 |
> | Chavez | Painter | 110 |
> | Zhang | Taylor | 102 |

## Transactions (§4.3)
**9.** Move 5,000 of budget from Finance to History as one transaction (roll it back to keep the lab clean).
> [!example]- Solution
> ```sql
> begin;
> update department set budget = budget - 5000 where dept_name = 'Finance';
> update department set budget = budget + 5000 where dept_name = 'History';
> select dept_name, budget from department
> where dept_name in ('Finance', 'History') order by dept_name;
> rollback;
> ```
>
> **Result** · 2 rows
>
> | dept_name | budget |
> |---|---|
> | Finance | 115000.00 |
> | History | 55000.00 |

## Integrity constraints (§4.4)
**10.** Add a named constraint so a course's credits must be between 1 and 6, and show that it rejects a 9-credit course.
> [!example]- Solution
> ```sql
> begin;
> alter table course add constraint credits_1_to_6 check (credits between 1 and 6);
> insert into course values ('CS-600', 'Huge Course', 'Comp. Sci.', 9);
> rollback;
> ```
>
>> [!failure] PostgreSQL error
>> ```text
>> ERROR: new row for relation "course" violates check constraint "credits_1_to_6"
>> DETAIL: Failing row contains (CS-600, Huge Course, Comp. Sci., 9).
>> ```

**11.** ⭐ What happens when you delete course CS-101, and why?
> [!example]- Solution
> ```sql
> begin;
> delete from course where course_id = 'CS-101';
> rollback;
> ```
>
>> [!failure] PostgreSQL error
>> ```text
>> ERROR: update or delete on table "course" violates foreign key constraint "prereq_prereq_id_fkey" on table "prereq"
>> DETAIL: Key (course_id)=(CS-101) is still referenced from table "prereq".
>> ```
>
> `section`, `teaches` and `takes` would cascade, but `prereq.prereq_id` has no `on delete` action, so the whole delete is rejected ([[FOREIGN KEY Constraint]]).

## Authorization (§4.6)
**12.** Create a role `ta` that can read `takes` and change **only** the `grade` column. Show that it can grade but can't change the year.
> [!example]- Solution
> ```sql
> begin;
> create role ta;
> grant select on takes to ta;
> grant update (grade) on takes to ta;
> set role ta;
> update takes set grade = 'B' where ID = '98988' and course_id = 'BIO-301';
> select ID, course_id, grade from takes where ID = '98988';
> update takes set year = 2011 where ID = '98988';
> rollback;
> ```
>
> **Result** · 2 rows
>
> | id | course_id | grade |
> |---|---|---|
> | 98988 | BIO-101 | A |
> | 98988 | BIO-301 | B |
>
>> [!failure] PostgreSQL error
>> ```text
>> ERROR: permission denied for table takes
>> ```

## Related
- [[Ch 3 SQL Exercises]] · [[Joins at a Glance]] · [[SQL Map]]
