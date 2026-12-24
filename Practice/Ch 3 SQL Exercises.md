---
book: "6e Ch 3"
chapter: 3
tags: [practice]
aliases: [chapter 3 exercises, sql practice, intro to sql exercises]
status: new
last_revised:
---
# Ch 3 SQL Exercises (University schema)

> [!tldr] How to use this
> 1. Write the query in DBeaver or psql against your lab ([[Setup]]).
> 2. Run it, **then** open the solution and compare both the SQL and the result.
>
> Every solution was run on the book's small dataset. Exercises that change data use `begin … rollback`, so your lab stays clean. These are in the spirit of the book's Practice Exercises 3.x, written for this vault.

## Basic queries (§3.3–3.4)
**1.** Titles of Comp. Sci. courses worth 3 credits.
> [!example]- Solution
> ```sql
> select title
> from course
> where dept_name = 'Comp. Sci.' and credits = 3;
> ```
>
> **Result** · 3 rows
>
> | title |
> |---|
> | Robotics |
> | Image Processing |
> | Database System Concepts |

**2.** IDs of all students taught by an instructor named Einstein, without duplicates.
> [!example]- Solution
> ```sql
> select distinct takes.ID
> from takes, instructor, teaches
> where takes.course_id = teaches.course_id
>   and takes.sec_id = teaches.sec_id
>   and takes.semester = teaches.semester
>   and takes.year = teaches.year
>   and teaches.ID = instructor.ID
>   and instructor.name = 'Einstein';
> ```
>
> **Result** · 1 row
>
> | id |
> |---|
> | 44553 |

**3.** Course IDs and titles whose title contains "Intro".
> [!example]- Solution
> ```sql
> select course_id, title
> from course
> where title like '%Intro%'
> order by course_id;
> ```
>
> **Result** · 3 rows
>
> | course_id | title |
> |---|---|
> | BIO-101 | Intro. to Biology |
> | CS-101 | Intro. to Computer Science |
> | EE-181 | Intro. to Digital Systems |

**4.** Rooms (building, room number, capacity) used by any section in Spring 2010.
> [!example]- Solution
> ```sql
> select distinct building, room_number, capacity
> from section natural join classroom
> where semester = 'Spring' and year = 2010
> order by building, room_number;
> ```
>
> **Result** · 5 rows
>
> | building | room_number | capacity |
> |---|---|---|
> | Packard | 101 | 500 |
> | Painter | 514 | 10 |
> | Taylor | 3128 | 70 |
> | Watson | 100 | 30 |
> | Watson | 120 | 50 |

## Set operations (§3.5)
**5.** ⭐ IDs of students who took a course in Fall 2009 **and** in Spring 2010.
> [!example]- Solution
> ```sql
> (select ID from takes where semester = 'Fall' and year = 2009)
> intersect
> (select ID from takes where semester = 'Spring' and year = 2010)
> order by ID;
> ```
>
> **Result** · 4 rows
>
> | id |
> |---|
> | 12345 |
> | 45678 |
> | 76543 |
> | 98765 |

## Aggregates (§3.7)
**6.** Highest salary of any instructor.
> [!example]- Solution
> ```sql
> select max(salary) as highest_salary from instructor;
> ```
>
> **Result** · 1 row
>
> | highest_salary |
> |---|
> | 95000.00 |

**7.** ⭐ All instructors who earn that highest salary (there could be several).
> [!example]- Solution
> ```sql
> select ID, name
> from instructor
> where salary = (select max(salary) from instructor);
> ```
>
> **Result** · 1 row
>
> | id | name |
> |---|---|
> | 22222 | Einstein |

**8.** ⭐ Second-highest salary.
> [!example]- Solution
> ```sql
> select max(salary) as second_highest
> from instructor
> where salary < (select max(salary) from instructor);
> ```
>
> **Result** · 1 row
>
> | second_highest |
> |---|
> | 92000.00 |

**9.** Number of students in each department, largest first.
> [!example]- Solution
> ```sql
> select dept_name, count(*) as students
> from student
> group by dept_name
> order by students desc, dept_name;
> ```
>
> **Result** · 7 rows
>
> | dept_name | students |
> |---|---|
> | Comp. Sci. | 4 |
> | Physics | 3 |
> | Elec. Eng. | 2 |
> | Biology | 1 |
> | Finance | 1 |
> | History | 1 |
> | Music | 1 |

**10.** ⭐ Enrolment (number of students) of each section offered in Fall 2009.
> [!example]- Solution
> ```sql
> select course_id, sec_id, count(ID) as enrollment
> from section natural join takes
> where semester = 'Fall' and year = 2009
> group by course_id, sec_id
> order by course_id;
> ```
>
> **Result** · 3 rows
>
> | course_id | sec_id | enrollment |
> |---|---|---|
> | CS-101 | 1 | 6 |
> | CS-347 | 1 | 2 |
> | PHY-101 | 1 | 1 |

**11.** Maximum enrolment across the Fall 2009 sections.
> [!example]- Solution
> ```sql
> select max(enrollment) as max_enrollment
> from (select count(ID) as enrollment
>       from section natural join takes
>       where semester = 'Fall' and year = 2009
>       group by course_id, sec_id) as e;
> ```
>
> **Result** · 1 row
>
> | max_enrollment |
> |---|
> | 6 |

**12.** ⭐ The section(s) that had that maximum enrolment.
> [!example]- Solution
> ```sql
> with sec_enrollment as (
>     select course_id, sec_id, count(ID) as enrollment
>     from section natural join takes
>     where semester = 'Fall' and year = 2009
>     group by course_id, sec_id
> )
> select course_id, sec_id, enrollment
> from sec_enrollment
> where enrollment = (select max(enrollment) from sec_enrollment);
> ```
>
> **Result** · 1 row
>
> | course_id | sec_id | enrollment |
> |---|---|---|
> | CS-101 | 1 | 6 |

**13.** Students (ID, name) who have taken more than two sections.
> [!example]- Solution
> ```sql
> select ID, name, count(*) as sections_taken
> from student natural join takes
> group by ID, name
> having count(*) > 2
> order by ID;
> ```
>
> **Result** · 2 rows
>
> | id | name | sections_taken |
> |---|---|---|
> | 12345 | Shankar | 4 |
> | 45678 | Levy | 3 |

## Subqueries (§3.8)
**14.** Departments whose budget is above the average budget.
> [!example]- Solution
> ```sql
> select dept_name, budget
> from department
> where budget > (select avg(budget) from department)
> order by dept_name;
> ```
>
> **Result** · 3 rows
>
> | dept_name | budget |
> |---|---|
> | Biology | 90000.00 |
> | Comp. Sci. | 100000.00 |
> | Finance | 120000.00 |

**15.** ⭐ Instructors who have never taught a section.
> [!example]- Solution
> ```sql
> select name
> from instructor as I
> where not exists (select * from teaches as T where T.ID = I.ID)
> order by name;
> ```
>
> **Result** · 3 rows
>
> | name |
> |---|
> | Califieri |
> | Gold |
> | Singh |

**16.** Courses that have no prerequisites.
> [!example]- Solution
> ```sql
> select course_id, title
> from course
> where course_id not in (select course_id from prereq)
> order by course_id;
> ```
>
> **Result** · 6 rows
>
> | course_id | title |
> |---|---|
> | BIO-101 | Intro. to Biology |
> | CS-101 | Intro. to Computer Science |
> | FIN-201 | Investment Banking |
> | HIS-351 | World History |
> | MU-199 | Music Video Production |
> | PHY-101 | Physical Principles |

**17.** ⭐ Students who have taken **every** course offered by the Physics department.
> [!example]- Solution
> ```sql
> select S.ID, S.name
> from student as S
> where not exists ((select course_id
>                    from course
>                    where dept_name = 'Physics')
>                   except
>                   (select T.course_id
>                    from takes as T
>                    where S.ID = T.ID));
> ```
>
> **Result** · 1 row
>
> | id | name |
> |---|---|
> | 44553 | Peltier |
>
> Try Biology too: the answer is empty, because nobody took BIO-399 ([[EXISTS and NOT EXISTS]]).

## Modification (§3.9)
**18.** Give every Comp. Sci. instructor a 10% raise.
> [!example]- Solution
> ```sql
> begin;
> update instructor
> set salary = salary * 1.10
> where dept_name = 'Comp. Sci.'
> returning name, salary;
> rollback;
> ```
>
> **Result** · 3 rows
>
> | name | salary |
> |---|---|
> | Srinivasan | 71500.00 |
> | Katz | 82500.00 |
> | Brandt | 101200.00 |

**19.** Delete every course that has never been offered as a section.
> [!example]- Solution
> ```sql
> begin;
> delete from course
> where course_id not in (select course_id from section)
> returning course_id, title;
> rollback;
> ```
>
> **Result** · 1 row
>
> | course_id | title |
> |---|---|
> | BIO-399 | Computational Biology |

**20.** Insert every student with more than 100 credits as an instructor in the same department with salary 30,000.
> [!example]- Solution
> ```sql
> begin;
> insert into instructor
>     select ID, name, dept_name, 30000
>     from student
>     where tot_cred > 100;
> select * from instructor where salary = 30000 order by ID;
> rollback;
> ```
>
> **Result** · 3 rows
>
> | id | name | dept_name | salary |
> |---|---|---|---|
> | 00128 | Zhang | Comp. Sci. | 30000.00 |
> | 23121 | Chavez | Finance | 30000.00 |
> | 98988 | Tanaka | Biology | 30000.00 |
>
> With the book's salary of 10,000 this fails: `check (salary > 29000)` ([[INSERT]]).

**21.** Recompute every student's `tot_cred` from the courses they passed.
> [!example]- Solution
> ```sql
> begin;
> update student as S
> set tot_cred = (select coalesce(sum(credits), 0)
>                 from takes natural join course
>                 where S.ID = takes.ID
>                   and takes.grade <> 'F'
>                   and takes.grade is not null);
> select ID, name, tot_cred from student order by ID;
> rollback;
> ```
>
> **Result** · 13 rows
>
> | id | name | tot_cred |
> |---|---|---|
> | 00128 | Zhang | 7 |
> | 12345 | Shankar | 14 |
> | 19991 | Brandt | 3 |
> | 23121 | Chavez | 3 |
> | 44553 | Peltier | 4 |
> | 45678 | Levy | 7 |
> | 54321 | Williams | 8 |
> | 55739 | Sanchez | 3 |
> | 70557 | Snow | 0 |
> | 76543 | Brown | 7 |
> | 76653 | Aoi | 3 |
> | 98765 | Bourikas | 7 |
> | 98988 | Tanaka | 4 |

## Related
- [[Ch 4 SQL Exercises]] · [[SQL Map]] · [[University Sample Data]]
