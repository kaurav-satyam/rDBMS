---
book: "6e §2.1"
chapter: 2
tags: [concept/relational-model]
aliases: [domain, atomic domain, atomicity of domains, null value, first normal form]
status: new
last_revised:
---
# Domain and Atomicity

> [!tldr]
> - **Domain**: the set of permitted values of an attribute (e.g. `salary`: positive numbers with 2 decimals).
> - **Atomic domain**: its elements are treated as **indivisible** units.
> - The relational model requires **all domains to be atomic**.
> - **NULL**: a special value in every domain, meaning **unknown** or **does not exist**.

## Atomic or not?
Atomicity is about **how you use the value**, not about the type itself.

| Attribute | Atomic? | Why |
|---|---|---|
| `salary = 95000` | ✅ | one indivisible number |
| `phone_numbers = {555-0100, 555-0199}` | ❌ | a *set* of values; you'd want to access each phone separately |
| `ID = 'CS-101'` | ✅ *if* treated as one value | ❌ if your programs pull out the department code `CS` from it; then you're using parts of it |

> [!tip] The book's warning
> Using `CS-101` to find the department ("starts with CS") encodes information in the ID, which makes the domain **non-atomic in practice** and breaks if the encoding changes. Store the department in its own attribute (`course.dept_name`), as the University schema does.

## NULL
- Every domain contains **null**, meaning the value is unknown or doesn't exist (e.g. a student with no phone).
- NULLs complicate operations and comparisons, so the book says to **avoid them where possible**.
- The full rules come in Ch 3: [[NULL Values]], [[Three-Valued Logic]], [[NULL Cheatsheet]].

## Quiz
> [!question]- Define *domain* and *atomic domain*.
> A domain is the set of allowed values for an attribute. A domain is atomic if its elements are considered indivisible units.

> [!question]- Is storing several phone numbers in one attribute atomic?
> No. The value is a set whose elements you need individually. Put the phone numbers in a separate relation instead.

> [!question]- What two meanings can NULL have?
> The value is **unknown**, or the value **does not exist**.

## Related
- [[Tuple, Relation, and Attribute]] · [[SQL Basic Types]] · [[User-Defined Types and Domains]]
