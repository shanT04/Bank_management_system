use dummy
create table students(
student_name varchar(100),
student_mark int,
department varchar(100)
)
insert into students values("Praveen",1,"CSE");
insert into students values("Manoj",2,"MECH");
insert into students values("karthi",3,"ECE");
insert into students values("Raja",4,"MECH");
insert into students values("Deepak",5,"CSE");
select * from students

//aggregate functions
select sum(student_mark) from students
select sum(student_mark) as totalmarks from students
select max(student_mark) from students
select min(student_mark) from students
select avg(student_mark) from students
select count(student_name) from students where department="CSE"

