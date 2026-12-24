---
book: "6e §3.8.1"
chapter: 3
tags: [sql/subquery, sql/predicate]
aliases: [in, not in, set membership, in list]
status: new
last_revised:
---
# IN and NOT IN (Set Membership)

> [!tldr]
> - `x in (subquery or list)`: TRUE if `x` equals **some** member.
> - `x not in (…)`: TRUE if `x` equals **no** member. ⚠️ If the set contains a **NULL**, `not in` is never TRUE, so it **returns nothing**.
> - Works with tuples too: `(a, b) in (select a, b …)`.

## IN with a subquery
Book example: *courses offered in Fall 2009 **and** Spring 2010*:

```sql
select distinct course_id
from section
where semester = 'Fall' and year = 2009
  and course_id in (select course_id
                    from section
                    where semester = 'Spring' and year = 2010);
```

**Result** · 1 row

| course_id |
|---|
| CS-101 |

## NOT IN
*Courses offered in Fall 2009 but **not** in Spring 2010:*

```sql
select distinct course_id
from section
where semester = 'Fall' and year = 2009
  and course_id not in (select course_id
                        from section
                        where semester = 'Spring' and year = 2010)
order by course_id;
```

**Result** · 2 rows

| course_id |
|---|
| CS-347 |
| PHY-101 |

## IN with an explicit list
```sql
select name, dept_name
from instructor
where dept_name in ('Music', 'History');
```

**Result** · 3 rows

| name | dept_name |
|---|---|
| Mozart | Music |
| El Said | History |
| Califieri | History |

## IN with tuples (book example)
*Number of distinct students who took a section taught by instructor 10101*:

```sql
select count(distinct ID) as students
from takes
where (course_id, sec_id, semester, year) in
      (select course_id, sec_id, semester, year
       from teaches
       where teaches.ID = '10101');
```

**Result** · 1 row

| students |
|---|
| 6 |

## ⚠️ The NOT IN + NULL trap
*Instructors who advise nobody:*

```sql
select name
from instructor
where ID not in (select i_ID from advisor)
order by name;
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

Now add **one** advisor row whose `i_ID` is NULL:

```sql
begin;
insert into advisor values ('70557', null);   -- one advisor row with a NULL i_ID

select name
from instructor
where ID not in (select i_ID from advisor)
order by name;
rollback;
```

**Result** · 0 rows (empty)

| name |
|---|

**Zero rows!** For Gold, `'33456' not in ('45565', …, NULL)` means `'33456' <> '45565' and … and '33456' <> NULL`. The last part is UNKNOWN, so the whole condition is UNKNOWN, not TRUE.

✅ Fix with `NOT EXISTS`, which isn't affected by NULLs:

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

(or add `where i_ID is not null` inside the subquery).

## Quiz
> [!question]- Why can `NOT IN (subquery)` return nothing at all?
> If the subquery returns a NULL, every `x <> NULL` is UNKNOWN, so `NOT IN` is never TRUE.

> [!question]- Rewrite `x in (select y from r)` using `some`.
> `x = some (select y from r)`.

## Related
- [[NOT IN with a NULL returns nothing]] · [[EXISTS and NOT EXISTS]] · [[SOME, ANY and ALL]] · [[Set Operations]] · [[Three-Valued Logic]]
