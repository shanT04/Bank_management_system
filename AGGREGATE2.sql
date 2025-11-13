select * from students
alter table students change student_mark mark int,
select student_name,mark from students

select student_name,mark from students order by mark asc
select student_name,mark from students order by mark desc

select avg(student_name),department from students 
group by department
select count(student_name),department from students 
group by department 

select count(student_name),department from students 
group by department 
order by count(student_name) 