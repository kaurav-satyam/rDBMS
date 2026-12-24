---
book: "6e Appendix A (University schema)"
chapter: 0
tags: [lab]
aliases: [setup, lab setup, docker setup, rdbms lab]
---
# Lab Setup: PostgreSQL + the book's University database

> [!tldr]
> - **PostgreSQL 18 in Docker**, with **all 11 University tables** and the book's **small sample data** (the data printed in the 6e figures).
> - Files: `Lab/compose.yaml`, `Lab/sql/01_schema.sql`, `Lab/sql/02_seed_small.sql`, `Lab/sql/03_verify.sql`. They're identical to db-book.com's 6e `DDL.sql` and `smallRelationsInsertFile.sql` (checked row by row).
> - Every example in this vault was run against exactly this data.
> - **Your running lab lives in `~/myfolder/rdbms-lab`** (compose project `rdbms-lab`, container `rdbms-postgres`). It was rebuilt from these files on 2026-12-23 and checked: all 135 read-only examples in the vault return identical results.

| Setting | Value |
|---|---|
| Lab folder | `~/myfolder/rdbms-lab` (`compose.yaml`, `sql/`, `Notes`) |
| Host / Port | `localhost` / `5432` |
| Database | `rdbms_lab` |
| User / Password | `developer` / `local_dev_password` |
| Client | DBeaver Community, or `psql` |

> [!tip] See the `.sql` files in Obsidian
> *Settings → Files and links → Detect all file extensions* (already switched on in this vault) shows `Lab/sql/*.sql` in the file explorer.

## Daily use
```bash
cd ~/myfolder/rdbms-lab
docker compose up -d                                              # start (data is kept between starts)
docker exec -it rdbms-postgres psql -U developer -d rdbms_lab     # open psql
docker compose stop                                               # stop
```

## Rebuild from scratch (back to the exact book state)
```bash
cd ~/myfolder/rdbms-lab
docker compose down -v      # deletes the container AND its volume (all data)
docker compose up -d        # first start runs sql/01_schema.sql → 02_seed_small.sql → 03_verify.sql
docker logs rdbms-postgres | grep -E "running|ERROR|init process complete"
```
The files in `~/myfolder/rdbms-lab/sql/` are copies of this vault's `Lab/sql/`. `Lab/compose.yaml` here in the vault is the same compose file, for setting up on a new machine.

> [!info] History
> On 2026-12-23 the lab was rebuilt from these book files. The earlier custom init script, which had extra rows and different types, was deleted. `~/myfolder/rdbms-lab/Notes` has the same commands in plain text.

## Verify
`03_verify.sql` should print:

| table | rows |
|---|---|
| classroom | 5 |
| department | 7 |
| course | 13 |
| instructor | 12 |
| section | 15 |
| teaches | 15 |
| student | 13 |
| takes | 22 |
| advisor | 9 |
| time_slot | 20 |
| prereq | 7 |

Every row is listed in [[University Sample Data]]; the schema and keys are in [[University Schema]].

## Reset only the data (after experiments)
```bash
docker exec -i rdbms-postgres psql -U developer -d rdbms_lab < Lab/sql/02_seed_small.sql
```

## Experiment safely
Wrap anything that changes data in a transaction and undo it:
```sql
begin;
delete from instructor where dept_name = 'Finance';
select * from instructor;       -- look at the effect
rollback;                       -- nothing happened
```
In **DBeaver**, keep auto-commit **on** for normal work; the `begin … rollback` block works either way. See [[Transactions]].

## Useful psql commands
| Command | Purpose |
|---|---|
| `docker exec -it rdbms-postgres psql -U developer -d rdbms_lab` | open psql |
| `\dt` | list tables |
| `\d instructor` / `\d+ instructor` | describe a table (columns, keys, checks, FKs) |
| `\dv`, `\di`, `\du` | list views, indexes, roles |
| `\x` | toggle expanded display (wide rows) |
| `\i file.sql` | run a file |
| `\conninfo` / `\q` | connection info / quit |

## Learning objective
Use this database to practise everything in Ch 2–4 now, and relational algebra, normalization, indexing, query optimisation and transactions in later chapters. Official companion site: <https://www.db-book.com/> (6e lab files: *Lab → Sample tables*).
