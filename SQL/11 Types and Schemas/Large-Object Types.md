---
book: "6e §4.5.4"
chapter: 4
tags: [sql/types, pg-differs]
aliases: [clob, blob, large object, LOB, bytea, text]
status: new
last_revised:
---
# Large-Object Types (CLOB, BLOB)

> [!tldr]
> For big data such as photos, videos, documents:
> - **`clob`**: character large object (big text)
> - **`blob`**: binary large object (images, PDFs…)
>
> e.g. `book_review clob(10KB)`, `image blob(10MB)`, `movie blob(2GB)`.
> Applications usually fetch a **locator** (a handle) and read the object piece by piece, rather than loading it all into memory.

## Standard vs PostgreSQL
| Book / standard | PostgreSQL equivalent |
|---|---|
| `clob(n)` | **`text`** (up to 1 GB) |
| `blob(n)` | **`bytea`** (up to 1 GB) |
| locators | the large-object API (`lo_*` functions, `oid` column) for objects over 1 GB or streaming |

```sql
create table book (
    isbn        varchar(13) primary key,
    review      text,      -- clob in the book
    cover_image bytea      -- blob in the book
);
```

> [!tip] In practice
> Large files are often stored **outside** the database (in a file system or object store), with only a path or URL in the table.

## Quiz
> [!question]- What's the difference between `clob` and `blob`?
> `clob` holds character data; `blob` holds raw binary data.

> [!question]- What's a locator, and why use one?
> A reference to a large object, so the application can read or write it in pieces instead of all at once.

## Related
- [[SQL Basic Types]] · [[User-Defined Types and Domains]]
