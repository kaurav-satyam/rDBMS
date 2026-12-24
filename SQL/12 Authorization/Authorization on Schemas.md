---
book: "6e §4.6.4"
chapter: 4
tags: [sql/authorization, pg-differs]
aliases: [references privilege, schema authorization, schema owner]
status: new
last_revised:
---
# Authorization on Schemas (and the REFERENCES Privilege)

> [!tldr]
> - Only the **owner of a schema** can change it: create or drop relations, add or drop attributes, add or drop indices.
> - Declaring a **foreign key** to someone else's table needs the **`references`** privilege on the referenced column(s):
>   `grant references (dept_name) on department to Mariano;`

## Why `references` needs its own privilege
A foreign key **restricts** what can happen to the referenced table: rows can't be deleted or have their key changed while referenced. Anyone able to declare a foreign key could therefore **block deletes and updates on your table**, so it has to be granted deliberately.

## In the lab
Without the privilege:

```sql
begin;
create role mariano;
grant create on schema public to mariano;
set role mariano;
create table my_courses (
    course_id  varchar(8),
    dept_name  varchar(20) references department
);
rollback;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: permission denied for table department
> ```

With `references (dept_name)` granted:

```sql
begin;
create role mariano;
grant create on schema public to mariano;
grant references (dept_name) on department to mariano;
set role mariano;
create table my_courses (
    course_id  varchar(8),
    dept_name  varchar(20) references department
);
select 'my_courses created' as result;
rollback;
```

**Result** · 1 row

| result |
|---|
| my_courses created |

> [!info] Book vs PostgreSQL
> - PostgreSQL also needs `create` on the **schema** to create tables in it. Since PostgreSQL 15, ordinary roles no longer get `create` on `public` automatically (hence the `grant create on schema public` above).
> - `grant usage on schema s` lets a role find objects in schema `s`; table privileges are granted separately.

## Quiz
> [!question]- Why is `references` a privilege at all?
> A foreign key can prevent deletions and updates on the referenced table, which is a form of control over someone else's data.

> [!question]- Who can add an attribute to a relation?
> The owner of the schema (relation). Schema changes can't be granted like data privileges in the standard.

## Related
- [[FOREIGN KEY Constraint]] · [[Schemas, Catalogs, and Environments]] · [[GRANT and REVOKE]]
