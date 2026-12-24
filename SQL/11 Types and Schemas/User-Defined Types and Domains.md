---
book: "6e §4.5.5"
chapter: 4
tags: [sql/types, sql/constraint, pg-differs]
aliases: [create type, create domain, distinct type, domain, user-defined types, strong typing]
status: new
last_revised:
---
# User-Defined Types and Domains

> [!tldr]
> | | `create type` (distinct type) | `create domain` |
> |---|---|---|
> | Example | `create type Dollars as numeric(12,2) final;` | `create domain DDollars as numeric(12,2) not null;` |
> | **Strongly typed?** | ✅ yes: comparing Dollars with Pounds is an error | ❌ no: compatible with its base type |
> | Constraints (`not null`, `check`) | ❌ | ✅ |
> | Default value | ❌ | ✅ |
>
> Types catch **logical** mistakes (adding dollars to pounds). Domains attach **constraints** to many columns at once.

## Domains in PostgreSQL
```sql
begin;
create domain dollars as numeric(12,2) not null;
create domain yearly_salary as numeric(8,2)
    constraint salary_value_test check (value >= 29000.00);
create temp table pay (ID varchar(5), bonus dollars, salary yearly_salary);
insert into pay values ('1', 500, 30000);
select * from pay;
insert into pay values ('2', 500, 1000);      -- breaks salary_value_test
rollback;
```

**Result** · 1 row

| id | bonus | salary |
|---|---|---|
| 1 | 500.00 | 30000.00 |

> [!failure] PostgreSQL error
> ```text
> ERROR: value for domain yearly_salary violates check constraint "salary_value_test"
> ```

```sql
begin;
create domain dollars as numeric(12,2) not null;
create temp table pay (ID varchar(5), bonus dollars);
insert into pay values ('3', null);           -- dollars does not allow NULL
rollback;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: domain dollars does not allow null values
> ```

Book's further domain example:
```sql
create domain degree_level varchar(10)
    constraint degree_level_test
    check (value in ('Bachelors', 'Masters', 'Doctorate'));
```
`value` refers to the value being checked.

## Distinct types (`create type … as numeric`)
```sql
create type dollars as numeric(12,2) final;
```

> [!failure] PostgreSQL error
> ```text
> ERROR: syntax error at or near "numeric"
> ```

> [!info] Book vs PostgreSQL
> - PostgreSQL's `create type` makes **composite**, **enum**, **range** or base types, **not** the standard's *distinct types* (`as numeric(12,2) final`).
> - The closest equivalents: a **domain** (no strong typing) or an **enum** for fixed value lists, e.g. `create type semester_t as enum ('Fall','Winter','Spring','Summer');`.
> - Drop or alter with `drop type` / `alter type`, and `drop domain` / `alter domain`.

## Quiz
> [!question]- Give two differences between types and domains in standard SQL.
> Domains can have constraints (`not null`, `check`) and defaults; distinct types can't. Distinct types are strongly typed; domains aren't.

> [!question]- What does `value` mean inside a domain's check?
> The value being assigned to a column of that domain.

## Related
- [[SQL Basic Types]] · [[CHECK Constraint]] · [[Domain and Atomicity]] · [[Default Values]]
