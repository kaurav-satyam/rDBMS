---
book: "6e §3.8.2"
chapter: 3
tags: [rule, sql/subquery]
aliases: [all empty set, vacuous truth, some empty set false]
status: new
last_revised:
---
# Comparing with ALL of an empty set is TRUE

> [!important] Rule
> `x op ALL (empty)` → **TRUE** for every x (vacuous truth).
> `x op SOME (empty)` → **FALSE**.
> So `> all (subquery)` can return **every** row when the subquery unexpectedly finds nothing.

## Demo
```sql
select 5 > all  (select salary from instructor where dept_name = 'Astronomy') as gt_all_of_empty,
       5 > some (select salary from instructor where dept_name = 'Astronomy') as gt_some_of_empty;
```

**Result** · 1 row

| gt_all_of_empty | gt_some_of_empty |
|---|---|
| t | f |

## Where it bites
"Instructors earning more than every Astronomy instructor": the department has none, so **all 12** instructors qualify. That's logically right but often not what you meant. Guard with `exists (…)` if an empty set should give no rows.

> [!tip] Contrast with `max`
> `salary > (select max(salary) … )` on an empty set compares with NULL → UNKNOWN → **no** rows. So `> all` and `> max` behave **differently** on empty sets.

## Related
- [[SOME, ANY and ALL]] · [[Aggregates ignore NULL]]
