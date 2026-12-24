---
book: "6e §4.6.1"
chapter: 4
tags: [sql/authorization]
aliases: [grant, revoke, granting privileges, revoking privileges, all privileges, public, column privileges]
status: new
last_revised:
---
# GRANT and REVOKE

> [!tldr]
> ```sql
> grant  <privilege list> on <relation or view> to   <user/role list>;
> revoke <privilege list> on <relation or view> from <user/role list>;
> ```
> - Privileges: `select`, `insert`, `update`, `delete`, `all privileges`, `references` ([[Authorization on Schemas]]).
> - **Column-level**: `update (budget)`, `insert (…)`: only those attributes.
> - **`public`** = all current and future users.
> - The creator of a relation automatically has all privileges on it.

## Book examples
```sql
grant select on department to Amit, Satoshi;
grant update (budget) on department to Amit, Satoshi;
revoke select on department from Amit, Satoshi;
revoke update (budget) on department from Amit, Satoshi;
```

## Column-level `update` in action
The clerk may change **only** `budget`:

```sql
begin;
create role clerk;
grant select, update (budget) on department to clerk;
set role clerk;
update department set budget = budget + 1 where dept_name = 'Music';
select dept_name, budget from department where dept_name = 'Music';
update department set building = 'Taylor' where dept_name = 'Music';
rollback;
```

**Result** · 1 row

| dept_name | budget |
|---|---|
| Music | 80001.00 |

> [!failure] PostgreSQL error
> ```text
> ERROR: permission denied for table department
> ```

The budget update worked; changing `building` was refused.

> [!note] Column-level `insert`
> With `grant insert (ID, name) on instructor`, the user may insert rows giving only those columns. The others get their default or NULL.

## Quiz
> [!question]- How do you let everyone read `course`?
> `grant select on course to public;`

> [!question]- A user has `update (budget)` on `department`. Can they run `update department set building = 'X'`?
> No. The privilege covers only the `budget` column.

## Related
- [[Roles]] · [[Grant Option and Revoking Privileges]] · [[Authorization]]
