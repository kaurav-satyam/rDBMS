---
tags: [map]
aliases: [home, start here, index]
---
# 🗺️ rDBMS Vault: Home

> [!tldr] What this vault is
> A revision and quick-reference vault for SQL and relational databases, following **Database System Concepts, 6th ed.** (Silberschatz, Korth, Sudarshan).
> Every SQL example runs on the book's **University database** in your local PostgreSQL lab, and every result table is real output.

## Start here
| I want to… | Go to |
|---|---|
| follow the book chapter by chapter | **[[Book Map]]** |
| quickly answer "how do I…?" / "is this allowed?" | **[[SQL Map]]** |
| revise what I haven't mastered yet | **[[Revision.base\|Revision dashboard]]** |
| test myself | [[Ch 1 Review Questions]] · [[Ch 2 Review Questions]] · [[Ch 3 SQL Exercises]] · [[Ch 4 SQL Exercises]] |
| set up or reset the database | [[Setup]] · [[University Schema]] · [[University Sample Data]] |

## One-page cheatsheets
[[SQL Logical Query Order]] · [[NULL Cheatsheet]] · [[Joins at a Glance]] · [[SQL Syntax Quick Reference]]

## Rules & Gotchas (the "am I sure?" notes)
- [[Non-aggregated columns must be in GROUP BY]]
- [[WHERE filters rows, HAVING filters groups]]
- [[SELECT aliases are not visible in WHERE]]
- [[Never compare with = NULL]]
- [[NOT IN with a NULL returns nothing]]
- [[Aggregates ignore NULL]]
- [[COUNT - rows vs values vs distinct values]]
- [[NATURAL JOIN matches every same-named column]]
- [[ON vs WHERE in outer joins]]
- [[UNION removes duplicates]]
- [[Comparing with ALL of an empty set is TRUE]]
- [[Scalar subquery must return at most one row]]
- [[Subquery in FROM needs an alias]]
- [[Order of UPDATE statements matters]]
- [[DROP TABLE vs DELETE FROM vs TRUNCATE]]
- [[CHECK passes when the condition is UNKNOWN]]
- [[A foreign key must reference a key]]
- [[An error aborts the whole transaction (PostgreSQL)]]

## How the vault is organised
```text
00 Home            ← you are here
Maps/              ← Book Map (by chapter), SQL Map (by task), Revision.base (dashboard)
Concepts/          ← theory: Introduction (Ch 1), Relational Model (Ch 2)
SQL/               ← one note per SQL feature, folders in book order (Ch 3–4)
Rules & Gotchas/   ← one rule per note, with ❌ wrong / ✅ right examples
Cheatsheets/       ← one-page summaries
Practice/          ← review questions and exercises with hidden, verified answers
Lab/               ← Docker + SQL files, schema, sample data
Templates/         ← templates for new notes (Ch 5 onwards)
```

## How every note is built
- **Frontmatter**: `book` (6e section), `chapter`, `tags`, `aliases`, **`status`** (`new` → `learning` → `solid`, i.e. *your* confidence), **`last_revised`**.
- **TL;DR** box at the top: the 10-second answer.
- Examples on the University DB, with **real PostgreSQL output** (errors included).
- **ℹ️ Book vs PostgreSQL** boxes where the two differ. Find them all with the tag `#pg-differs`.
- **Quiz**: folded questions; click to reveal the answer.

## Revision routine
1. Open **[[Revision.base|Revision dashboard]]** → *Not yet solid*.
2. Read the TL;DR, cover the rest, answer the **Quiz** questions.
3. Re-run one example in your lab and change it a little.
4. Update `status` and set `last_revised` to today.

## Adding Ch 5+ notes
Use *Templates → Insert template* (`SQL Note`, `Concept Note`, `Rule Note`), fill in `book:`, and link the note from [[Book Map]].
