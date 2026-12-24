---
book: "6e §4.2.3"
chapter: 4
tags: [sql/view, pg-differs]
aliases: [materialized view, view maintenance, refresh materialized view]
status: new
last_revised:
---
# Materialized Views

> [!tldr]
> A **materialized view** **stores** its result like a table, so queries on it are fast, but the stored copy can go **stale**.
> Keeping it current is **view maintenance**, done **immediately** (on every change), **lazily** (when the view is read), or **periodically**.

## PostgreSQL: maintenance is manual
PostgreSQL only refreshes when you ask (`refresh materialized view`):

```sql
begin;
create materialized view dept_total_mv as
    select dept_name, sum(salary) as total
    from instructor
    group by dept_name;
update instructor set salary = salary + 10000 where dept_name = 'Music';
select total as music_total_before_refresh from dept_total_mv where dept_name = 'Music';
refresh materialized view dept_total_mv;
select total as music_total_after_refresh from dept_total_mv where dept_name = 'Music';
rollback;
```

**Result** · 1 row

| music_total_before_refresh |
|---|
| 40000.00 |

**Result** · 1 row

| music_total_after_refresh |
|---|
| 50000.00 |

Music's total changed from 40,000 to 50,000 in the base table, but the materialized view kept showing **40,000** until the refresh.

> [!info] Book vs PostgreSQL
> - The book describes automatic maintenance (immediate or deferred). **PostgreSQL has none**: run `refresh materialized view v` yourself, e.g. on a schedule.
> - `refresh materialized view concurrently v` lets readers keep querying during the refresh (it needs a unique index on the view).
> - Oracle and SQL Server ("indexed views") can maintain them automatically.

## When to use one
| Use a materialized view when… | Use a normal view when… |
|---|---|
| the query is expensive (big aggregations) and read often | the data must always be current |
| slightly stale data is acceptable | the query is cheap |

## Quiz
> [!question]- What's the main risk of a materialized view?
> Stale data: the stored result doesn't change when the base tables do, until it's maintained or refreshed.

> [!question]- Name the three timing strategies for view maintenance.
> Immediate (on every update), lazy (when the view is accessed), periodic.

## Related
- [[Views]] · [[Updatable Views]]
