---
book: "6e §3.9.3"
chapter: 3
tags: [sql/dml]
aliases: [update, update set, updates, update with subquery]
status: new
last_revised:
---
# UPDATE

> [!tldr]
> ```sql
> update r
> set A1 = expr1, A2 = expr2
> where P;              -- no WHERE = update EVERY row
> ```
> As with delete, the DBMS **tests all rows first, then updates**. When different rows need different changes, use **one** update with **`case`**, not several updates: the order of separate updates matters.

## Simple update
*5% raise for instructors earning under 70,000:*

```sql
begin;
update instructor
set salary = salary * 1.05
where salary < 70000
returning name, salary;
rollback;
```

**Result** · 4 rows

| name | salary |
|---|---|
| Srinivasan | 68250.00 |
| Mozart | 42000.00 |
| El Said | 63000.00 |
| Califieri | 65100.00 |

## ⚠️ Two updates, wrong order
Goal: salaries **over 80,000** get **3%**, the rest get **5%**.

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

Kim and Singh were at 80,000. The first update raised them to 84,000; the second then saw them as "> 80,000" and raised them **again** (to 86,520). Reversing the order (3% update first) fixes it, but it's fragile.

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

Every row is changed exactly once, based on its **original** value. See [[CASE Expression]].

## Scalar subquery in SET: book example
Recompute every student's `tot_cred` from the courses they passed (grade not 'F' and not NULL):

```sql
begin;
update student as S
set tot_cred = (select coalesce(sum(credits), 0)
                from takes natural join course
                where S.ID = takes.ID
                  and takes.grade <> 'F'
                  and takes.grade is not null);
select ID, name, tot_cred from student order by ID;
rollback;
```

**Result** · 13 rows

| id | name | tot_cred |
|---|---|---|
| 00128 | Zhang | 7 |
| 12345 | Shankar | 14 |
| 19991 | Brandt | 3 |
| 23121 | Chavez | 3 |
| 44553 | Peltier | 4 |
| 45678 | Levy | 7 |
| 54321 | Williams | 8 |
| 55739 | Sanchez | 3 |
| 70557 | Snow | 0 |
| 76543 | Brown | 7 |
| 76653 | Aoi | 3 |
| 98765 | Bourikas | 7 |
| 98988 | Tanaka | 4 |

The numbers drop because the sample data's `tot_cred` values are made up and don't match `takes`. `coalesce(…, 0)` gives Snow 0 instead of NULL; the book writes it as `case when sum(credits) is not null then sum(credits) else 0 end`.

## Quiz
> [!question]- Why can two separate `update` statements give a different result than one `update` with `case`?
> A row changed by the first update can then also match the second update's condition, and get changed twice.

> [!question]- What does `update instructor set salary = salary * 1.05;` do?
> Raises **every** instructor's salary by 5%: no `where`, so every row.

## Related
- [[CASE Expression]] · [[Order of UPDATE statements matters]] · [[Scalar Subqueries]] · [[Correlated Subqueries]] · [[DELETE]] · [[INSERT]]
