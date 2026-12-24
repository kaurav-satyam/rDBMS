---
book: "6e §4.4.3"
chapter: 4
tags: [sql/constraint, pg-differs]
aliases: [unique, unique constraint, candidate key constraint, nulls not distinct]
status: new
last_revised:
---
# UNIQUE Constraint

> [!tldr]
> `unique (A1, …, Am)`: no two rows may have equal values on all of A1…Am, which makes the attributes a **candidate key** ([[Keys]]).
> Unlike a primary key, unique attributes **may be NULL**, and **several rows may have NULL** (NULL isn't equal to NULL).

## Syntax
```sql
create table instructor (
    ID       varchar(5) primary key,
    email    varchar(50) unique,           -- column form
    name     varchar(20),
    dept_name varchar(20),
    unique (name, dept_name)               -- table form, for several columns
);
```

## NULLs are allowed, duplicates aren't
```sql
begin;
create temp table phone_book (
    person  varchar(20) primary key,
    phone   varchar(12) unique
);
insert into phone_book values ('Avi', '555-0100'), ('Hank', null), ('Sudarshan', null);
select * from phone_book;                         -- two NULL phones are fine
insert into phone_book values ('Korth', '555-0100');   -- duplicate non-NULL value
rollback;
```

**Result** · 3 rows

| person | phone |
|---|---|
| Avi | 555-0100 |
| Hank | null |
| Sudarshan | null |

> [!failure] PostgreSQL error
> ```text
> ERROR: duplicate key value violates unique constraint "phone_book_phone_key"
> DETAIL: Key (phone)=(555-0100) already exists.
> ```

Hank and Sudarshan both have a NULL phone (fine); Korth can't reuse 555-0100.

> [!info] PostgreSQL 15+: `nulls not distinct`
> To allow at most **one** NULL, declare `unique nulls not distinct`:
>
> ```sql
> begin;
> create temp table phone_book2 (
>     person  varchar(20) primary key,
>     phone   varchar(12) unique nulls not distinct      -- PostgreSQL 15+
> );
> insert into phone_book2 values ('Hank', null), ('Sudarshan', null);
> rollback;
> ```
>
>> [!failure] PostgreSQL error
>> ```text
>> ERROR: duplicate key value violates unique constraint "phone_book2_phone_key"
>> DETAIL: Key (phone)=(null) already exists.
>> ```

## `primary key` vs `unique`
| | `primary key` | `unique` |
|---|---|---|
| How many per table | one | any number |
| NULLs | ❌ not allowed | ✅ allowed (multiple) |
| Can be referenced by a foreign key | ✅ | ✅ |

> [!warning] Don't confuse with the UNIQUE *predicate*
> `unique (subquery)` in a `where` clause ([[UNIQUE Predicate]]) is a different thing, and PostgreSQL doesn't support it.

## Quiz
> [!question]- Can two rows both have NULL in a `unique` column?
> Yes (standard and PostgreSQL default). In PostgreSQL 15+ you can forbid it with `nulls not distinct`.

> [!question]- Can a foreign key reference a `unique` column that isn't the primary key?
> Yes. It references a candidate key.

## Related
- [[Keys]] · [[Integrity Constraints]] · [[FOREIGN KEY Constraint]]
