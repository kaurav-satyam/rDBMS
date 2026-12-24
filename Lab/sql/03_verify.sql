-- Row counts after loading 01_schema.sql + 02_seed_small.sql
select 'classroom'  as table_name, count(*) as records from classroom  union all
select 'department',               count(*)            from department union all
select 'course',                   count(*)            from course     union all
select 'instructor',               count(*)            from instructor union all
select 'section',                  count(*)            from section    union all
select 'teaches',                  count(*)            from teaches    union all
select 'student',                  count(*)            from student    union all
select 'takes',                    count(*)            from takes      union all
select 'advisor',                  count(*)            from advisor    union all
select 'time_slot',                count(*)            from time_slot  union all
select 'prereq',                   count(*)            from prereq;
