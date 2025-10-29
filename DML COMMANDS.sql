use it_company;

-- creating new table
create table employee(
emp_id int auto_increment, -- column level constraint
name varchar(40) not null, -- column level constraint
age tinyint,
department varchar(20),
salary int unsigned not null, -- column level constraint
gender enum("Male","Female","Other"),
location varchar(25) not null default "India",
primary key(emp_id),  -- table level constraint
check(age>18)   -- table level constraint 
);

insert into employee(name,age,department,salary,gender,location)values('chaitanya',22,'hr',20000,'Male','Ponnur');
select * from employee;

insert into employee(name,age,department,salary,gender,location)
values("Manohar",25,"IT",45000,"Male","USA"),
("Madhav",23,"development",50000,"Male",default),
("Jivaa",22,"HR",45000,"Female",default);

select * from employee;

insert into employee(name,age,department,salary,gender,location)values('',22,'hr',20000,'Male','Ponnur'); 
select * from employee;
insert into employee(name,age,department,salary,gender,location)values(chaitanya,16,'hr',20000,'Male','Ponnur'); 
select * from employee;
insert into employee(name,age,department,salary,gender,location)values(chaitanya,16,'hr',20000,null,'Ponnur'); 
insert into employee(name,age,department,salary,gender,location)values("chaitanya",25,null,20000,null,'Ponnur'); 
select * from employee;
-- inserting record salary as negative value
insert into employee(name,age,department,salary,gender,location)values("chaitanya",25,null,-20000,null,'Ponnur'); 
-- inserting gender as other name for out of the given
insert into employee(name,age,department,salary,gender,location)values("chaitanya",25,"hr",20000,one,'Ponnur'); 
select * from employee; 

alter table employee add branch varchar(30);
describe employee;
alter table employee add education varchar(30) default "B.Tech";
select * from employee;
alter table employee drop column branch;
select * from employee;
alter table employee add Marital_status  enum("Married","unmarried");