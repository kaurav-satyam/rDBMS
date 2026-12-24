---
book: "6e §4.6.2"
chapter: 4
tags: [sql/authorization, pg-differs]
aliases: [role, create role, set role, current_role, role hierarchy]
status: new
last_revised:
---
# Roles

> [!tldr]
> A **role** is a named bundle of privileges. Grant privileges **to the role** once, then grant the **role to users** (or to other roles).
> When someone joins or leaves, you change one membership instead of dozens of grants.

## Book example: instructor → dean → Amit
```sql
create role instructor;
grant select on takes to instructor;
create role dean;
grant instructor to dean;     -- a dean can do whatever an instructor can
grant dean to Amit;           -- Amit gets dean's AND instructor's privileges
```

Run in the lab (role names changed slightly), then acting as `amit`:

```sql
begin;
create role instructor_role;
create role dean;
create role amit;
grant select on takes to instructor_role;
grant instructor_role to dean;
grant dean to amit;
set role amit;                                   -- act as amit
select count(*) as takes_rows_amit_can_see from takes;
select count(*) from instructor;                 -- no privilege on instructor
rollback;
```

**Result** · 1 row

| takes_rows_amit_can_see |
|---|
| 22 |

> [!failure] PostgreSQL error
> ```text
> ERROR: permission denied for table instructor
> ```

Amit can read `takes` through the chain amit → dean → instructor_role, but has no privilege on `instructor`.

## Privileges of a user =
its own grants + the privileges of **all roles granted to it, directly or indirectly** (the role graph).

> [!info] Book vs PostgreSQL
> - In PostgreSQL, **users and roles are the same thing**: a "user" is a role with `login`. `create user amit` = `create role amit login`.
> - `set role r` switches the current privileges to `r`; `reset role` switches back.
> - `current_role` / `current_user` show who you are acting as.

## Quiz
> [!question]- Why use roles instead of granting to each user?
> To manage privileges in one place. Adding or removing a person is a single grant or revoke of the role.

> [!question]- Amit has role `dean`, which has role `instructor`. Can Amit `select` from `takes`?
> Yes. Privileges flow through the chain of granted roles.

## Related
- [[GRANT and REVOKE]] · [[Grant Option and Revoking Privileges]] · [[Authorization]]
