---
book: "6e §4.6"
chapter: 4
tags: [sql/authorization, hub]
aliases: [authorization, privileges, access control, security]
status: new
last_revised:
---
# Authorization (hub)

> [!tldr]
> Users get **privileges** on parts of the database:
> - on **data**: `select` (read), `insert`, `update`, `delete`, or `all privileges`;
> - on the **schema**: creating, altering and dropping relations (the schema owner), and `references`.
>
> Privileges are given with `grant` and taken back with `revoke`. **Roles** group privileges. The privilege to grant a privilege is itself a privilege (`with grant option`).

## Map of this folder
| Topic | Book | Note |
|---|---|---|
| `grant` / `revoke`, column-level privileges, `public` | §4.6.1 | [[GRANT and REVOKE]] |
| Roles | §4.6.2 | [[Roles]] |
| Views as a security tool | §4.6.3 | [[Authorization on Views]] |
| Schema changes, `references` privilege | §4.6.4 | [[Authorization on Schemas]] |
| `with grant option`, authorization graph, cascading revoke | §4.6.5–4.6.6 | [[Grant Option and Revoking Privileges]] |

> [!example] Try it in the lab
> PostgreSQL roles are **cluster-wide**, but `create role` is transactional, so every example here runs inside `begin … rollback` and leaves no roles behind. `set role x` lets the superuser test "as user x".

## Quiz
> [!question]- What are the four basic data privileges?
> `select`, `insert`, `update`, `delete`.

> [!question]- Which DDL concept from Ch 1 is this the SQL side of?
> The **authorization** information stored in the data dictionary ([[DDL - Data Definition Language]]).

## Related
- [[Database Users and Administrators]] · [[Views]] · [[Why Database Systems]] (security problems)
