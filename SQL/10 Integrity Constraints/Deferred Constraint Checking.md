---
book: "6e §4.4.6"
chapter: 4
tags: [sql/constraint, sql/transaction, pg-differs]
aliases: [initially deferred, deferrable, set constraints, integrity violation during a transaction]
status: new
last_revised:
---
# Deferred Constraint Checking

> [!tldr]
> Normally a constraint is checked **after each statement**. Some valid situations need a temporary violation **inside** a transaction, e.g. two people who are each other's spouse.
> Declare the constraint **`initially deferred`** (or `deferrable` + `set constraints … deferred`) and it's checked **at commit** instead.

## Book example: spouses reference each other
Whichever person you insert first references someone who doesn't exist yet.

Not deferrable, so the first insert fails:
```sql
begin;
create temp table person (
    name    varchar(20) primary key,
    spouse  varchar(20) references person (name)
);
insert into person values ('John', 'Mary');   -- Mary does not exist yet
rollback;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: insert or update on table "person" violates foreign key constraint "person_spouse_fkey"
> DETAIL: Key (spouse)=(Mary) is not present in table "person".
> ```

Deferred, so both inserts succeed and the check passes at commit:
```sql
begin;
create temp table person (
    name    varchar(20) primary key,
    spouse  varchar(20),
    foreign key (spouse) references person (name)
        deferrable initially deferred
);
insert into person values ('John', 'Mary');   -- allowed for now
insert into person values ('Mary', 'John');
commit;                                       -- constraint checked HERE: passes
select * from person;
```

**Result** · 2 rows

| name | spouse |
|---|---|
| John | Mary |
| Mary | John |

If the transaction ends with the constraint still broken, **`commit` fails** and everything is rolled back:
```sql
begin;
create temp table person (
    name    varchar(20) primary key,
    spouse  varchar(20),
    foreign key (spouse) references person (name)
        deferrable initially deferred
);
insert into person values ('John', 'Mary');   -- Mary never gets inserted
commit;                                       -- check fails at COMMIT -> rolled back
```

> [!failure] PostgreSQL error
> ```text
> ERROR: insert or update on table "person" violates foreign key constraint "person_spouse_fkey"
> DETAIL: Key (spouse)=(Mary) is not present in table "person".
> ```

## Syntax
```sql
foreign key (spouse) references person (name)
    deferrable initially deferred        -- checked at commit by default

-- or: deferrable initially immediate, and defer it only when needed:
set constraints all deferred;            -- inside a transaction
```

> [!info] Book vs PostgreSQL
> PostgreSQL can defer **`unique`, `primary key`, `foreign key` and exclusion** constraints, but **not** `check` or `not null`.
>
> The book's alternative without deferral: insert the first person with `spouse = NULL`, insert the second, then `update` the first. NULL foreign keys always satisfy the constraint.

## Quiz
> [!question]- When is an `initially deferred` constraint checked?
> At the **end of the transaction** (commit).

> [!question]- What happens if a deferred constraint is still violated at commit?
> The commit fails and the whole transaction is rolled back.

## Related
- [[FOREIGN KEY Constraint]] · [[Transactions]] · [[Integrity Constraints]]
