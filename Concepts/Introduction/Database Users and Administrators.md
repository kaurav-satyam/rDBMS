---
book: "6e §1.12"
chapter: 1
tags: [concept/intro]
aliases: [DBA, database administrator, naive users, sophisticated users, specialized users]
status: new
last_revised:
---
# Database Users and Administrators

> [!tldr]
> **4 kinds of users**: naive, application programmers, sophisticated, specialized.
> The **DBA** (database administrator) has central control over the data and the programs that access it, and has **5 main functions**.

## Users
| User | How they use the DB | Example |
|---|---|---|
| **Naive users** | Through application interfaces and forms written for them | A student registering for a course on the web |
| **Application programmers** | Write application programs | A developer building the registration app |
| **Sophisticated users** | Write queries directly in a query language or analysis tool | An analyst exploring enrolment trends |
| **Specialized users** | Write specialized applications that don't fit the usual framework | CAD systems, expert systems, complex data types |

## DBA functions
1. **Schema definition**: writes the DDL that creates the original schema.
2. **Storage structure and access-method definition**.
3. **Schema and physical-organization modification**, as needs change or for performance.
4. **Granting authorization for data access**, which is recorded in the data dictionary ([[Authorization]]).
5. **Routine maintenance**: periodic **backups**, making sure there is enough free **disk space**, **monitoring** running jobs for performance.

> [!tip] Memory hook for the DBA: **"S-S-M-G-R"**
> **S**chema definition, **S**torage definition, **M**odification, **G**ranting authorization, **R**outine maintenance.

## Quiz
> [!question]- A data analyst writes SQL directly against the warehouse. Which user type is that?
> **Sophisticated user**.

> [!question]- List the DBA's routine-maintenance tasks.
> Periodic backups, ensuring enough free disk space, monitoring jobs (e.g. for performance).

## Related
- [[Database Architecture]] · [[GRANT and REVOKE]] · [[Roles]]
