---
book: "6e §3.4.2"
chapter: 3
tags: [sql/query, sql/predicate, pg-differs]
aliases: [like, not like, ilike, pattern matching, wildcard, escape, upper, lower, trim, concatenation, string functions, similar to]
status: new
last_revised:
---
# String Operations and LIKE

> [!tldr]
> - Strings use **single quotes**: `'Comp. Sci.'`. A quote inside a string is doubled: `'It''s right'`.
> - Comparison is **case-sensitive** in the SQL standard and PostgreSQL (`'comp. sci.' <> 'Comp. Sci.'`).
> - `LIKE` patterns: **`%`** matches any substring (even empty), **`_`** matches exactly one character.
> - Functions: `upper()`, `lower()`, `trim()`, concatenation **`||`**.

## LIKE with `%`
Departments whose building name contains "Watson":

```sql
select dept_name, building
from department
where building like '%Watson%';
```

**Result** · 2 rows

| dept_name | building |
|---|---|
| Biology | Watson |
| Physics | Watson |

## LIKE with `_`
Course IDs that are `CS-1` followed by **exactly two** characters:

```sql
select course_id, title
from course
where course_id like 'CS-1__';
```

**Result** · 2 rows

| course_id | title |
|---|---|
| CS-101 | Intro. to Computer Science |
| CS-190 | Game Design |

| Pattern | Matches |
|---|---|
| `'Intro%'` | starts with "Intro" |
| `'%Comp%'` | contains "Comp" |
| `'___'` | exactly 3 characters |
| `'___%'` | at least 3 characters |

## Case sensitivity
```sql
select title from course where title like 'intro%';
```

**Result** · 0 rows (empty)

| title |
|---|

```sql
select title from course where title ilike 'intro%';
```

**Result** · 3 rows

| title |
|---|
| Intro. to Biology |
| Intro. to Computer Science |
| Intro. to Digital Systems |

> [!info] Book vs PostgreSQL
> - Standard SQL and PostgreSQL: `like` is **case-sensitive**. The book notes that MySQL and SQL Server are case-insensitive by default.
> - PostgreSQL adds **`ilike`** (case-insensitive). The portable way is `lower(title) like 'intro%'`.
> - SQL:1999's `similar to` (regex-like patterns) works in PostgreSQL, which also has `~` for POSIX regex.

## Escaping `%` and `_`
To match a *literal* `%` or `_`, define an escape character:

```sql
select 'ab%cd' like 'ab\%cd' escape '\' as literal_percent_matches,
       'abXcd' like 'ab\%cd' escape '\' as x_matches;
```

**Result** · 1 row

| literal_percent_matches | x_matches |
|---|---|
| t | f |

`like 'ab\%cd%' escape '\'` means "starts with ab%cd". Use `not like` for the opposite.

## String functions and quotes
```sql
select upper(name)                         as upper_name,
       lower(name)                         as lower_name,
       length(name)                        as len,
       name || ' (' || dept_name || ')'    as labelled,
       trim('   ' || name || '   ')        as trimmed
from instructor
where dept_name = 'History';
```

**Result** · 2 rows

| upper_name | lower_name | len | labelled | trimmed |
|---|---|---|---|---|
| EL SAID | el said | 7 | El Said (History) | El Said |
| CALIFIERI | califieri | 9 | Califieri (History) | Califieri |

```sql
select 'It''s right' as escaped_quote;
```

**Result** · 1 row

| escaped_quote |
|---|
| It's right |

## Quiz
> [!question]- What's the difference between `%` and `_`?
> `%` matches any sequence of characters (including none); `_` matches exactly one character.

> [!question]- Write a pattern for course titles containing "Bio" anywhere, ignoring case, that works in any DBMS.
> `where lower(title) like '%bio%'`

> [!question]- How do you write the string *It's* in SQL?
> `'It''s'`: double the single quote.

## Related
- [[Predicates]] · [[SELECT FROM WHERE]] · [[CASE Expression]]
