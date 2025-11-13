use dummy
create table employee(
id int,
f_name varchar(100),
l_name varchar(100),
dept varchar(100),
salary int
)
insert into employee(id,f_name,l_name,dept,salary)
values
(1,"JOHN","DOE","HR",55000),
(2,"JANE","SMITH","IT",60000),
(3,"BOB","JOHNSON","IT",62000),
(4,"ALICE","WILLIAMS","HR",54000),
(5,"EVA","DAVIS","FINANCE",58000),
(6,"MIKE","BROWN","FINANCE",59000);
select*from employee

select * from employee 
order by l_name asc
select * from employee 

select * from employee 
where dept="IT"
order by salary desc

select count(*) from employee where dept="IT"
//strength of employees in each dept
select count(*),dept from employee 
group by dept

//avg salary of all dept
select avg(salary),dept from employee 
group by dept 
order by dept asc

//find max salary avg dept
select avg(salary) from employee
group by dept 
order by avg(salary) desc
limit 1
 // limit used to print no of rows we want

select dept,avg(salary) from employee 
group by dept
having avg(salary)<60000

select dept,avg(salary),count(*) from employee
group by dept
having avg(salary)>55000 or count(*)>2;