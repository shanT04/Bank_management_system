use dummy
create table students(
id int,
name varchar(100),
age int)
alter table students add column grade varchar(100)
alter table students change grade FinalGrade varchar(100)
insert into students(id,name,age,FinalGrade)values
(101,"John Doe",20,"A"),
(102,"Jane Smith",22,"B"),
(103,"Bob Johnson",19,"C"),
(104,"Alice Brown",21,"A"),
(105,"Charlie Davis",20,"B"),
(106,"Emma Watson",23,"A"),
(107,"Micheal Lee",20,"C"),
(108,"Olivia Moore",19,"B"),
(109,"William Turner",21,"A"),
(110,"Sophia Roudriguez",22,"C");
select * from students
update students set age=21 where id=101
delete from students where id=101
select * from students where age>=19
select * from students where name="William Turner" or name="Alice Brown"
select * from students where name in ("William Turner","Alice Brown")
select * from students
where FinalGrade in ("A","B") and age>=20
select * from students
where age between 18 and 20
select count(*) from students
select avg(age) from students
select avg(age) from students
where FinalGrade in ("A","B")
select count(name),Finalgrade from students
group by Finalgrade order by Finalgrade
insert into students values(111,"John",25,"C")
select count(*),FinalGrade from students group by FinalGrade 
order by finalgrade desc limit 1
select avg(age),FinalGrade from students
group by Finalgrade
having avg(age)>20
select FinalGrade,count(name) from students 
group by FinalGrade
having count(name)<4
select name,age from students
where Finalgrade="A" or Finalgrade="B"
order by age desc
select * from students
order by FinalGrade asc,name asc
delete table students