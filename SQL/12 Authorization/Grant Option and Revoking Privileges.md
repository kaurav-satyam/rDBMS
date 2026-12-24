---
book: "6e §4.6.5–4.6.6"
chapter: 4
tags: [sql/authorization, pg-differs]
aliases: [with grant option, authorization graph, cascade revoke, restrict, revoke grant option for, granted by, transfer of privileges]
status: new
last_revised:
---
# Grant Option and Revoking Privileges

> [!tldr]
> - `grant … with grant option`: the receiver may **pass the privilege on** to others.
> - Grants form an **authorization graph** rooted at the DBA. A user holds a privilege **only if there is a path to them from the root**.
> - `revoke` is **cascading** by default: revoking from U also revokes everything U granted on (if no other path remains). `restrict` makes it fail instead.

## Passing a privilege on
A plain grant **can't** be passed on:

```sql
begin;
create role u1;
create role u2;
create role u3;
grant select on department to u1 with grant option;
grant select on department to u2;              -- plain grant, no grant option
set role u2;
grant select on department to u3;              -- u2 tries to pass it on
rollback;
```

> [!warning] PostgreSQL warning
> ```text
> WARNING: no privileges were granted for "department"
> ```

> [!info] PostgreSQL detail
> PostgreSQL doesn't raise an error here, only a **warning** that nothing was granted. Watch for warnings, not just errors.

## Authorization graph (book §4.6.5)
```mermaid
flowchart TD
    DBA((DBA)) --> U1 & U2 & U3
    U1 --> U4
    U2 --> U4
    U2 --> U5
```
U4 got the privilege from both U1 and U2. If U1's privilege is revoked, U4 **keeps** it through U2. If U2's is revoked, U5 loses it (no other path), and U4 keeps it through U1.

## Revoking: RESTRICT vs CASCADE
u1 got `select` with grant option and passed it to u2:

```sql
begin;
create role u1;
create role u2;
grant select on department to u1 with grant option;
set role u1;
grant select on department to u2;              -- u1 passes the privilege on
reset role;
select grantee, privilege_type, grantor, is_grantable
from information_schema.role_table_grants
where table_name = 'department' and grantee in ('u1', 'u2')
order by grantee;
revoke select on department from u1;           -- default RESTRICT: refused
rollback;
```

**Result** · 2 rows

| grantee | privilege_type | grantor | is_grantable |
|---|---|---|---|
| u1 | SELECT | postgres | YES |
| u2 | SELECT | u1 | NO |

> [!failure] PostgreSQL error
> ```text
> ERROR: dependent privileges exist
> HINT: Use CASCADE to revoke them too.
> ```

```sql
begin;
create role u1;
create role u2;
grant select on department to u1 with grant option;
set role u1;
grant select on department to u2;
reset role;
revoke select on department from u1 cascade;   -- removes u1's AND u2's privilege
select count(*) as grants_left
from information_schema.role_table_grants
where table_name = 'department' and grantee in ('u1', 'u2');
rollback;
```

**Result** · 1 row

| grants_left |
|---|
| 0 |

| Form | Effect |
|---|---|
| `revoke … from u1` | **Standard (book):** cascading is the default. **PostgreSQL:** default is `restrict`, so it fails if dependent grants exist (as above) |
| `revoke … from u1 restrict` | error if any cascade would be needed |
| `revoke … from u1 cascade` | also removes the grants u1 made (u2 loses it) |
| `revoke grant option for select on department from u1` | u1 keeps `select` but can no longer pass it on |

> [!info] Book vs PostgreSQL: the default differs
> The **book** says revoking cascades by default. **PostgreSQL's** default is `restrict` ("dependent privileges exist"), so you must write `cascade` explicitly.

## Avoiding unwanted cascades: `granted by current_role`
Book scenario: a dean grants privileges personally. When the dean leaves and their privileges are revoked, the grants they made would cascade away. Granting **as a role** instead (`set role dean; grant … granted by current_role`) attaches the grant to the role, so it survives when the person leaves.

## Quiz
> [!question]- When does a user still hold a privilege after one of their grantors is revoked?
> When there's still another path from the root (DBA) to them in the authorization graph.

> [!question]- What's the default behaviour of `revoke` in the book vs PostgreSQL?
> Book: cascade. PostgreSQL: restrict (fails if dependent grants exist).

> [!question]- How do you remove only the right to pass a privilege on?
> `revoke grant option for <privilege> on <relation> from <user>;`

## Related
- [[GRANT and REVOKE]] · [[Roles]] · [[Authorization]]
