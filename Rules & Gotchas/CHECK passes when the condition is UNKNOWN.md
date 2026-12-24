---
book: "6e §4.4.4"
chapter: 4
tags: [rule, sql/constraint, sql/null]
aliases: [check null, check constraint null]
status: new
last_revised:
---
# CHECK passes when the condition is UNKNOWN

> [!important] Rule
> A `check (P)` constraint rejects a row only when P is **FALSE**. If a NULL makes P **UNKNOWN**, the row is **accepted**. To forbid NULL as well, add **`not null`**.

## Demo: `check (salary > 29000)` accepts NULL
```sql
begin;
-- check (salary > 29000) evaluates to UNKNOWN for NULL -> row is accepted
insert into instructor values ('99002', 'Hopper', 'Comp. Sci.', null);
select * from instructor where ID = '99002';
rollback;
```

**Result** · 1 row

| id | name | dept_name | salary |
|---|---|---|---|
| 99002 | Hopper | Comp. Sci. | null |

## Contrast with WHERE
| Context | Keeps a row when P is… |
|---|---|
| `WHERE`, `HAVING`, `ON` | TRUE only |
| `CHECK` | TRUE **or UNKNOWN** (anything but FALSE) |

## Related
- [[CHECK Constraint]] · [[Three-Valued Logic]] · [[NOT NULL Constraint]] · [[Updatable Views]] (an insert through a view leaves salary NULL)
