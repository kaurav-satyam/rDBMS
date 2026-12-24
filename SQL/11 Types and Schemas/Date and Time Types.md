---
book: "6e §4.5.1"
chapter: 4
tags: [sql/types]
aliases: [date, time, timestamp, interval, extract, current_date, cast date]
status: new
last_revised:
---
# Date and Time Types

> [!tldr]
> | Type | Example literal | Holds |
> |---|---|---|
> | `date` | `date '2009-09-01'` | year, month, day |
> | `time` | `time '09:30:00'` | hour, minute, second (optional fractions: `time(p)`) |
> | `timestamp` | `timestamp '2009-09-01 09:30:00'` | date + time (`with time zone` optional) |
> | `interval` | `interval '1 day 2 hours'` | a period of time |
>
> - `extract(field from d)` gets the year, month, day, hour…
> - `date − date` gives an interval (in PostgreSQL, an integer number of days).
> - `current_date`, `current_time`, `current_timestamp`, `localtimestamp` give "now".

## Literals
```sql
select date '2009-09-01'                  as a_date,
       time '09:30:00'                    as a_time,
       timestamp '2009-09-01 09:30:00'    as a_timestamp,
       interval '1 day 2 hours'           as an_interval;
```

**Result** · 1 row

| a_date | a_time | a_timestamp | an_interval |
|---|---|---|---|
| 2009-09-01 | 09:30:00 | 2009-09-01 09:30:00 | 1 day 02:00:00 |

## Arithmetic and `extract`
```sql
select extract(year  from date '2009-09-01')        as yr,
       extract(month from date '2009-09-01')        as mon,
       date '2010-01-15' - date '2009-09-01'        as days_between,
       date '2009-09-01' + interval '1 month'       as plus_one_month;
```

**Result** · 1 row

| yr | mon | days_between | plus_one_month |
|---|---|---|---|
| 2009 | 9 | 136 | 2009-10-01 00:00:00 |

## Converting strings: `cast`
```sql
select cast('2009-09-01' as date) as standard_cast,
       '2009-09-01'::date         as postgres_shortcut;
```

**Result** · 1 row

| standard_cast | postgres_shortcut |
|---|---|
| 2009-09-01 | 2009-09-01 |

`cast(e as t)` is standard SQL; `e::t` is PostgreSQL shorthand.

> [!tip] Always use ISO format
> Write dates as `'YYYY-MM-DD'`. It's unambiguous and sorts correctly as text. `'01/02/2009'` could mean January 2 or February 1 depending on settings.

## Quiz
> [!question]- How do you get the year of a date `d`?
> `extract(year from d)`.

> [!question]- What does `date '2010-01-15' - date '2009-09-01'` return in PostgreSQL?
> `136`: the number of days between them.

## Related
- [[SQL Basic Types]] · [[Default Values]] (e.g. `default current_date`) · [[User-Defined Types and Domains]]
