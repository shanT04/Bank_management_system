use dummy;
create table student(
Name varchar(100),
Department varchar(100),
Marks_scored int,
);
alter table student add column city varchar(100)
alter table student add column age int;

select * from student 
insert into student values("John","CSE",98 ,"CH",22)
insert into student values("Praveen","AI",78,"CH",45)
insert into student values("Suresh","EEE",67,"CH",34)

set sql_safe_updates=0;
update student set age=23;
select * from student
set sql_safe_updates=1;

set sql_safe_updates=0;
update student set Department="Computer" where Department="CSE";

select * from student

delete from student where department="Computer"