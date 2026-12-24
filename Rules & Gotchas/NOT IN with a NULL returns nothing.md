---
book: "6e §3.6, §3.8.1"
chapter: 3
tags: [rule, sql/null, sql/subquery]
aliases: [not in null trap, not in returns empty]
status: new
last_revised:
---
# NOT IN with a NULL returns nothing

> [!important] Rule
> If the list or subquery after `NOT IN` contains **even one NULL**, `NOT IN` is **never TRUE**, so the query returns **no rows**. Use **`NOT EXISTS`**, or filter NULLs out of the subquery.

## ❌ One NULL wipes out the result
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

## ✅ NOT EXISTS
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

## Why
`x not in (a, b, NULL)` ≡ `x <> a and x <> b and x <> NULL`. The last part is UNKNOWN, so the whole condition is at best UNKNOWN, never TRUE ([[Three-Valued Logic]]).

## Related
- [[IN and NOT IN]] · [[EXISTS and NOT EXISTS]] · [[NULL Cheatsheet]]
