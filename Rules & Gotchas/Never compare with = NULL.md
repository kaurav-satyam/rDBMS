---
book: "6e §3.6"
chapter: 3
tags: [rule, sql/null]
aliases: [= null, is null vs = null]
status: new
last_revised:
---
# Never compare with `= NULL`

> [!important] Rule
> `x = null` and `x <> null` are **always UNKNOWN**, never TRUE. Use **`x is null`** / **`x is not null`**.

## ❌ Wrong
```sql
select ID, course_id
from takes
where grade = null;
```

**Result** · 0 rows (empty)

| id | course_id |
|---|---|

## ✅ Right
```sql
select ID, course_id, sec_id, semester, year
from takes
where grade is null;
```

**Result** · 1 row

| id | course_id | sec_id | semester | year |
|---|---|---|---|---|
| 98988 | BIO-301 | 1 | Summer | 2010 |

## Related trap: `<>` silently skips NULL rows
```sql
select (select count(*) from takes)                    as total_rows,
       (select count(*) from takes where grade = 'A')  as grade_a,
       (select count(*) from takes where grade <> 'A') as grade_not_a;
```

**Result** · 1 row

| total_rows | grade_a | grade_not_a |
|---|---|---|
| 22 | 7 | 14 |

To include the NULL row: `where grade <> 'A' or grade is null`.

## Related
- [[NULL Values]] · [[Three-Valued Logic]] · [[NULL Cheatsheet]]
