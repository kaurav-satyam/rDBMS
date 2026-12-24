---
book: "6e Ch 2"
chapter: 2
tags: [practice]
aliases: [chapter 2 questions, relational model review, relational algebra exercises]
status: new
last_revised:
---
# Ch 2 Review Questions

> [!tldr] How to use this
> Answer first, then open. The relational-algebra answers also give the SQL equivalent, so you can run it in your lab and check.

## Concepts
**1.** ⭐ Map these terms: relation, tuple, attribute → table words.
> [!example]- Answer
> Relation = table, tuple = row, attribute = column. → [[Tuple, Relation, and Attribute]]

**2.** Why is the order of tuples in a relation irrelevant, and why can't a relation contain duplicates?
> [!example]- Answer
> A relation is a mathematical **set** of tuples: sets have no order and no duplicates. (SQL tables are multisets.) → [[Tuple, Relation, and Attribute]]

**3.** Is a `phone_numbers` attribute holding several numbers atomic? Why does it matter?
> [!example]- Answer
> No. The relational model requires atomic domains; a set-valued attribute should become a separate relation. → [[Domain and Atomicity]]

**4.** ⭐ Define superkey, candidate key, primary key. Give one of each for `instructor`.
> [!example]- Answer
> Superkey: uniquely identifies tuples, e.g. {ID, name}. Candidate key: a minimal superkey, {ID}. Primary key: the chosen candidate key, ID. → [[Keys]]

**5.** All instructor names in the sample data are distinct. Is `name` a candidate key?
> [!example]- Answer
> No. A key must hold for **every** legal instance, not just the current one. → [[Keys]]

**6.** ⭐ What are the referencing and referenced relations in `takes.ID → student.ID`?
> [!example]- Answer
> `takes` is referencing; `student` is referenced. → [[Foreign Keys and Referential Integrity]]

**7.** ⭐ Why is `section.time_slot_id` not a foreign key, even though every value must exist in `time_slot`?
> [!example]- Answer
> `time_slot_id` alone isn't a key of `time_slot` (key: time_slot_id, day, start_hr, start_min). It's a referential-integrity constraint that isn't a foreign key. → [[A foreign key must reference a key]]

**8.** How does a schema diagram show primary keys and foreign keys?
> [!example]- Answer
> Primary-key attributes are underlined; foreign keys are arrows to the referenced relation's primary key. → [[Schema Diagrams]]

**9.** Name the three "pure" relational query languages and classify them as procedural or not.
> [!example]- Answer
> Relational algebra (procedural); tuple relational calculus and domain relational calculus (nonprocedural). → [[Relational Query Languages]]

## Relational algebra: write the expression
Use σ, Π, ⋈, ×, ∪, ∩, −. The SQL equivalent is given so you can run it.

**10.** All instructors in the Physics department.
> [!example]- Answer
> $\sigma_{dept\_name = "Physics"}(instructor)$
> ```sql
> select * from instructor where dept_name = 'Physics';
> ```

**11.** Names of instructors earning more than 90,000.
> [!example]- Answer
> $\Pi_{name}(\sigma_{salary > 90000}(instructor))$ → Einstein, Brandt
> ```sql
> select distinct name from instructor where salary > 90000;
> ```

**12.** ⭐ Names of instructors together with the titles of the courses they teach.
> [!example]- Answer
> $\Pi_{name, title}(instructor \bowtie teaches \bowtie \Pi_{course\_id, title}(course))$
> Projecting `course` first stops `dept_name` from joining by accident (the [[NATURAL JOIN matches every same-named column|natural join trap]]).

**13.** IDs of students who have **not** taken any course.
> [!example]- Answer
> $\Pi_{ID}(student) - \Pi_{ID}(takes)$ → 70557
> ```sql
> select ID from student except select ID from takes;
> ```

**14.** Course IDs offered in Fall 2009 **or** in Spring 2010.
> [!example]- Answer
> $\Pi_{course\_id}(\sigma_{semester="Fall" \wedge year=2009}(section)) \cup \Pi_{course\_id}(\sigma_{semester="Spring" \wedge year=2010}(section))$ → 8 courses ([[Set Operations]]).

**15.** How many tuples are in $instructor \times department$ for the sample data, and how many in $instructor \bowtie department$?
> [!example]- Answer
> 12 × 7 = **84** in the product; **12** in the natural join (each instructor matches exactly one department). → [[Relational Operations]]

## Related
- [[Book Map]] · [[Ch 1 Review Questions]] · [[Ch 3 SQL Exercises]]
