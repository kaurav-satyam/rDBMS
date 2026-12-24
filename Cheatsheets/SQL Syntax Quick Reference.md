---
book: "6e Ch 3–4"
chapter: 4
tags: [cheatsheet]
aliases: [sql syntax, sql cheat sheet, syntax reference]
status: new
last_revised:
---
# SQL Syntax Quick Reference (Ch 3–4)

> [!tldr] One page of syntax. Each heading links to the full note.

## Query: [[SELECT FROM WHERE]]
```sql
with t (c1, c2) as (select …)                       -- WITH Clause
select [distinct] expr [as alias], …
from   r1 [as a] [inner | left | right | full] join r2 [as b]
           on <pred> | using (cols)                  -- or: natural join
where  <pred>
group by cols
having <pred on groups>
order by expr [asc | desc] [nulls first | last], …;
```

## Predicates: [[Predicates]]
```sql
x between a and b        x like 'ab%_'  [escape '\']     x is [not] null
x [not] in (list | subquery)        x op some|any|all (subquery)
[not] exists (subquery)             (a, b) = (c, d)
```

## Set operations: [[Set Operations]]
```sql
(query) union [all] (query)    intersect [all]    except [all]
```

## Data definition: [[CREATE TABLE]]
```sql
create table r (
    A  type [not null] [default v] [unique] [check (P)],
    …,
    primary key (A1, …),
    foreign key (A1, …) references s [(B1, …)]
        [on delete cascade | set null | set default]
        [on update cascade | …],
    [constraint name] unique (A1, …),
    [constraint name] check (P)
);
alter table r add A type;   alter table r drop A;
alter table r add constraint name check (P);
drop table r;
create index name on r (A1, …);
create domain d as type [not null] [check (value …)];
create table t (like r);    create table t as (query) with data;
create schema s;
```

## Data modification: [[INSERT]] · [[UPDATE]] · [[DELETE]]
```sql
insert into r [(A1, …)] values (…), (…);
insert into r [(A1, …)] select …;
update r set A = expr [, …] [where P];
update r set A = case when P1 then e1 when P2 then e2 else e0 end;
delete from r [where P];
```

## Views: [[Views]]
```sql
create view v [(c1, …)] as query [with check option];
create materialized view mv as query;   refresh materialized view mv;   -- PostgreSQL
```

## Transactions: [[Transactions]]
```sql
begin;   …   commit;  |  rollback;
savepoint sp;   rollback to savepoint sp;
```

## Authorization: [[Authorization]]
```sql
grant select, insert, update (A), delete, references (A) on r to u | role | public [with grant option];
revoke … on r from u [cascade | restrict];
revoke grant option for select on r from u;
create role ro;   grant ro to u;   set role ro;
```

## Related
- [[SQL Logical Query Order]] · [[Joins at a Glance]] · [[NULL Cheatsheet]]
