use dummy 
create table fruit(
name varchar(100),
price int
)
//DML commands-Data Manipulation Language - Insert ,Update,Delete

insert into fruit values("Apple",100)
insert into fruit values("Grape",60)
insert into fruit values("Banana",20)

select * from fruit

update fruit set price="150" where name="Apple"
update fruit set name="mango" where name="Banana"
select name,price from fruit
select * from fruit where name="Apple"

alter table fruit add quantity_aval varchar(100)
delete from fruit where quantity_aval is null

//DQL-Data Query Language-select
select * from fruit


//delete from fruit - to delete all values
//delete from fruit where name="Apple" - to del a particular row
