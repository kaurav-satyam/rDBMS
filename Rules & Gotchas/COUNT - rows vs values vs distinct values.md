---
book: "6e §3.7.1, §3.7.4"
chapter: 3
tags: [rule, sql/aggregation, sql/null]
aliases: ["count(*)", "count(column)", "count(distinct)", count star vs count column]
status: new
last_revised:
---
# COUNT: rows vs values vs distinct values

> [!important] Rule
> | Form | Counts |
> |---|---|
> | `count(*)` | **rows** (NULLs included) |
> | `count(col)` | rows where `col` is **not NULL** |
> | `count(distinct col)` | **distinct non-NULL** values of `col` |
>
> `count(distinct *)` is **not allowed**. On an empty input, `count` returns **0** (never NULL).

## Proof on `takes`
```sql
select count(*)              as all_rows,
       count(grade)          as rows_with_grade,
       count(distinct grade) as distinct_grades
from takes;
```

**Result** · 1 row

| all_rows | rows_with_grade | distinct_grades |
|---|---|---|
| 22 | 21 | 9 |

## Duplicates: count teaching rows vs instructors
```sql
select count(ID)          as teaching_rows,
       count(distinct ID) as distinct_instructors
from teaches
where semester = 'Spring' and year = 2010;
```

**Result** · 1 row

| teaching_rows | distinct_instructors |
|---|---|
| 7 | 6 |

## Outer joins: count a column from the optional side
To count 0 for instructors who teach nothing, count a column from `teaches`, **not** `*`:

```sql
select I.ID, I.name, count(T.course_id) as sections_taught
from instructor as I left outer join teaches as T on I.ID = T.ID
group by I.ID, I.name
order by I.ID;
```

**Result** · 12 rows

| id | name | sections_taught |
|---|---|---|
| 10101 | Srinivasan | 3 |
| 12121 | Wu | 1 |
| 15151 | Mozart | 1 |
| 22222 | Einstein | 1 |
| 32343 | El Said | 1 |
| 33456 | Gold | 0 |
| 45565 | Katz | 2 |
| 58583 | Califieri | 0 |
| 76543 | Singh | 0 |
| 76766 | Crick | 2 |
| 83821 | Brandt | 3 |
| 98345 | Kim | 1 |

`count(*)` would give Gold 1 instead of 0, because the NULL-padded row is still a row.

## Related
- [[Aggregate Functions]] · [[Aggregation with NULL and Boolean Values]] · [[Aggregates ignore NULL]]
