---
book: "6e §4.5.2"
chapter: 4
tags: [sql/ddl, sql/types]
aliases: [default, default value, default clause]
status: new
last_revised:
---
# Default Values

> [!tldr]
> `A D default v`: if an insert doesn't give A a value, it gets **v** instead of NULL.
> You can also write the keyword **`default`** in a `values` list to ask for the default explicitly.

## Book example: `tot_cred default 0`
```sql
begin;
create temp table student_demo (
    ID         varchar(5) primary key,
    name       varchar(20) not null,
    dept_name  varchar(20),
    tot_cred   numeric(3,0) default 0
);
insert into student_demo (ID, name, dept_name) values ('12789', 'Newman', 'Comp. Sci.');
insert into student_demo values ('12790', 'Oldman', 'Physics', default);
select * from student_demo;
rollback;
```

**Result** · 2 rows

| id | name | dept_name | tot_cred |
|---|---|---|---|
| 12789 | Newman | Comp. Sci. | 0 |
| 12790 | Oldman | Physics | 0 |

Both students got `tot_cred = 0`: Newman because the column wasn't listed, Oldman because of the explicit `default` keyword.

## Useful defaults
```sql
tot_cred    numeric(3,0) default 0,
created_on  date         default current_date,
status      varchar(10)  default 'active'
```

## Quiz
> [!question]- A column has no default and isn't listed in an `insert`. What value does it get?
> NULL (or an error if it's `not null`).

> [!question]- How do you explicitly ask for a column's default inside `values (…)`?
> Write the keyword `default` in that position.

## Related
- [[CREATE TABLE]] · [[INSERT]] · [[NOT NULL Constraint]]
