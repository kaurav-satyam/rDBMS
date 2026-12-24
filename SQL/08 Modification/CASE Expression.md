---
book: "6e §3.9.3"
chapter: 3
tags: [sql/query, sql/dml]
aliases: [case, case when, conditional expression, if then else in sql]
status: new
last_revised:
---
# CASE Expression

> [!tldr]
> ```sql
> case
>     when pred1 then result1
>     when pred2 then result2
>     ...
>     else result0          -- optional; no ELSE and no match = NULL
> end
> ```
> Returns the result of the **first** `when` that is TRUE. It's an **expression**, so it works anywhere a value can go: `select`, `where`, `order by`, `update … set`.

## In `select`: label rows
```sql
select ID, course_id, grade,
       case
           when grade in ('A', 'A-')  then 'excellent'
           when grade like 'B%'       then 'good'
           when grade is null         then 'not graded yet'
           else 'needs work'
       end as remark
from takes
where ID in ('12345', '98988');
```

**Result** · 6 rows

| id | course_id | grade | remark |
|---|---|---|---|
| 12345 | CS-101 | C | needs work |
| 12345 | CS-190 | A | excellent |
| 12345 | CS-315 | A | excellent |
| 12345 | CS-347 | A | excellent |
| 98988 | BIO-101 | A | excellent |
| 98988 | BIO-301 | null | not graded yet |

Order matters: `'A-'` is caught by the first `when`, before `like 'B%'` gets a look. The NULL grade needs its own `is null` test, because `grade in (…)` and `grade like …` are UNKNOWN for NULL.

## In `update`: different changes for different rows
```sql
begin;
update instructor
set salary = case
                 when salary <= 80000 then salary * 1.05
                 else salary * 1.03
             end;
select name, salary from instructor where name in ('Kim', 'Singh', 'Wu') order by name;
rollback;
```

**Result** · 3 rows

| name | salary |
|---|---|
| Kim | 84000.00 |
| Singh | 84000.00 |
| Wu | 92700.00 |

The textbook use of `case` (§3.9.3): it avoids the [[Order of UPDATE statements matters|update-order problem]].

## Simple CASE form
```sql
case dept_name
    when 'Physics' then 'Science'
    when 'Biology' then 'Science'
    else 'Other'
end
```
This compares one expression with constants (`=` comparisons). It can't test for NULL; use the searched form for that.

## Quiz
> [!question]- What does `case` return if no `when` matches and there is no `else`?
> **NULL**.

> [!question]- Why does `when grade in ('A','A-')` never match a NULL grade?
> `NULL in (…)` is UNKNOWN, not TRUE. Add `when grade is null`.

## Related
- [[UPDATE]] · [[NULL Values]] · [[Order of UPDATE statements matters]]
