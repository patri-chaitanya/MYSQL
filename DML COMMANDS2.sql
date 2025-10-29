use it_company;

-- create new table
create table employee2(
Id int auto_increment,
Name varchar(40) Not null,
Gender enum('Male','Female') Not null,
dept varchar(20) not null,
salary int unsigned not null,
primary key(Id)
);

-- adding new column
alter table employee2 add Age tinyint Not null;
-- description of table
describe employee2;
insert into employee2(Name,Age,Gender,dept,salary)
values("Seenu",22,"Male","IT",45000),
("Manoj",22,"Male","IT",45000),
("Ravi",22,"Male","Sales",45000),
("Siri",22,"Female","IT",39000),
("Anshu",22,"Female","Sales",36000),
("Gheethu",21,"Female","IT",50000),
("Sai",22,"Female","IT",50000),
("Ramu",29,"Male","Sales",35000),
("Somu",30,"Male","IT",30000);

-- select name and dept from employee2 table
select name,dept from employee2;

-- select only IT dept records
select dept from employee2 where dept='IT';

-- select the IT and Sales dept records
select * from employee2 where dept='IT' or dept='Sales';

-- update salary records whose id is 5 
update employee2 set salary=55000 where id=5;
select  * from employee2;
-- select records whose salary more than 30000
select * from employee2 where salary>30000;

-- select IT dept records and whose salary more than 30000
select * from employee2 where dept="IT" and salary>30000; 





