---
book: "6e §4.1.2"
chapter: 4
tags: [rule, sql/join]
aliases: [left join where clause, outer join becomes inner join, filter in on clause]
status: new
last_revised:
---
# ON vs WHERE in outer joins

> [!important] Rule
> In an **outer** join, a condition on the **optional (NULL-padded) side** must go in **`ON`**. In `WHERE` it removes the padded rows and turns the outer join into an **inner** join.
> (For inner joins, `ON` and `WHERE` are equivalent.)

## ❌ Filter in WHERE: Peltier and Snow vanish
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

## ✅ Filter in ON: everyone kept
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

## The book's version of the same point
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

The 23rd row is Snow's NULL-padded row, which `where student.ID = takes.ID` (NULL → UNKNOWN) discards.

## Why
`ON` decides **which rows match** (unmatched left rows are still kept, padded with NULL). `WHERE` runs **afterwards** on the joined result, and `NULL = 'Spring'` is UNKNOWN → row dropped.

## Related
- [[Outer Joins]] · [[Join Conditions - ON and USING]] · [[Three-Valued Logic]]
