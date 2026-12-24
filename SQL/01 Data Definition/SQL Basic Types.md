---
book: "6e §3.2.1"
chapter: 3
tags: [sql/ddl, pg-differs]
aliases: [data types, char, varchar, numeric, int, smallint, real, double precision, float]
status: new
last_revised:
---
# SQL Basic Types

> [!tldr]
> | Type | Meaning |
> |---|---|
> | `char(n)` | **fixed**-length string, padded with spaces to *n* |
> | `varchar(n)` | **variable**-length string, at most *n* characters |
> | `int` / `smallint` | integers (machine-dependent sizes) |
> | `numeric(p, d)` | exact number: *p* digits in total, *d* after the decimal point |
> | `real`, `double precision` | floating point (approximate) |
> | `float(n)` | floating point with at least *n* digits of precision |
>
> Every type allows **NULL** unless you forbid it. **Book's advice: use `varchar`, not `char`.**

## `numeric(p, d)`
`numeric(3,1)` stores 44.5 but **not** 444.5 (needs 4 digits) or 0.32 (rounded to 1 decimal). In the University schema, `salary numeric(8,2)` holds up to 999999.99.

```sql
select 3.14159::numeric(4,2) as rounded_to_2dp,
       7 / 2                 as int_division,
       7 / 2.0               as numeric_division,
       7::real / 2           as real_division;
```

**Result** · 1 row

| rounded_to_2dp | int_division | numeric_division | real_division |
|---|---|---|---|
| 3.14 | 3 | 3.5000000000000000 | 3.5 |

> [!warning] Integer division
> `7 / 2` is **3** when both sides are integers. Write `7 / 2.0` or cast to get 3.5. A classic source of wrong averages and percentages.

Too many digits is an error, not a silent truncation:

```sql
select 123.456::numeric(4,2);
```

> [!failure] PostgreSQL error
> ```text
> ERROR: numeric field overflow
> DETAIL: A field with precision 4, scale 2 must round to an absolute value less than 10^2.
> ```

## `char` vs `varchar`: the padding trap
`char(10)` stores 'Avi' as 'Avi' + 7 spaces. The book warns that comparing a `char` with a `varchar` may then fail in some databases, so it recommends `varchar` everywhere.

```sql
select octet_length('Avi'::char(10))      as stored_bytes,
       length('Avi'::char(10))            as length_ignoring_pad,
       'Avi'::char(10) = 'Avi'::varchar(10) as char_equals_varchar;
```

**Result** · 1 row

| stored_bytes | length_ignoring_pad | char_equals_varchar |
|---|---|---|
| 10 | 3 | t |

> [!info] Book vs PostgreSQL
> - PostgreSQL stores the padding (10 bytes) but treats trailing spaces in `char(n)` as **insignificant**, so the comparison above is `true`. Other databases may say `false`; the book's warning still stands.
> - PostgreSQL has `text` (unlimited length), which it prefers internally; `varchar` without *n* is the same as `text`.
> - `nvarchar` (Unicode, mentioned in the book) doesn't exist in PostgreSQL: all strings are Unicode (UTF-8).

## Quiz
> [!question]- Can `numeric(3,1)` store 44.5? 444.5? 0.32?
> 44.5 yes. 444.5 no (needs 4 digits → overflow error). 0.32 is rounded to 0.3.

> [!question]- Why does the book recommend `varchar` over `char`?
> `char` pads values with spaces, and comparing `char` with `varchar` values can give surprising results depending on the database.

> [!question]- What does `select 7 / 2` return in PostgreSQL?
> `3`: integer division.

## Related
- [[CREATE TABLE]] · [[Domain and Atomicity]] · [[Date and Time Types]] · [[Large-Object Types]] · [[User-Defined Types and Domains]]
