---
book: "6e §3.3.3"
chapter: 3
tags: [rule, sql/join]
aliases: [natural join trap, natural join pitfall]
status: new
last_revised:
---
# NATURAL JOIN matches every same-named column

> [!important] Rule
> `natural join` equates **all** attributes with the same name, including ones you didn't mean (like `dept_name` in both `instructor` and `course`). Prefer **`join … using (col)`** or **`join … on`**.

## ❌ Silently loses rows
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

## ✅ Join `course` on `course_id` only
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

## Why
After `instructor natural join teaches`, the result has `dept_name` (the instructor's department). `course` also has `dept_name` (the course's department). The next natural join requires them to be **equal**, so instructors teaching outside their department disappear.

> [!tip] Hidden time bomb
> A natural join that's correct today can break tomorrow if someone adds a column with a matching name to either table.

## Related
- [[Natural Join]] · [[Join Conditions - ON and USING]]
