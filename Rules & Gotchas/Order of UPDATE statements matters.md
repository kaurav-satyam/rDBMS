---
book: "6e §3.9.3"
chapter: 3
tags: [rule, sql/dml]
aliases: [update order, double update, use case in update]
status: new
last_revised:
---
# Order of UPDATE statements matters

> [!important] Rule
> When different rows need different changes, separate `update` statements can hit the **same row twice**. Use **one `update` with `case`**.

## ❌ Two updates: Kim and Singh get raised twice
```sql
begin;
update instructor set salary = salary * 1.05 where salary <= 80000;  -- runs first
update instructor set salary = salary * 1.03 where salary >  80000;  -- hits Kim & Singh AGAIN
select name, salary from instructor where name in ('Kim', 'Singh', 'Wu') order by name;
rollback;
```

**Result** · 3 rows

| name | salary |
|---|---|
| Kim | 86520.00 |
| Singh | 86520.00 |
| Wu | 92700.00 |

## ✅ One update with CASE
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

## Why
After the first statement raised them to 84,000, they matched the second statement's `salary > 80000` too. A single `case` decides each row's new value from its **original** value, exactly once.

## Related
- [[UPDATE]] · [[CASE Expression]]
