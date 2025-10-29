use it_company;
select * from employee2;
-- create a new table from an existing table
-- syntax:
-- CREATE TABLE NEW_TABLE_NAME AS SELCT * FROM SOURCE_TABLE_NAME;
create table Employee2_backup as select * from employee2;

-- select the Employee2_backup table
select * from Employee2_backup;


-- creating new table using an existing table and selecting particular columns 
create table EMP_Ids as select id,dept from employee2;

-- checking the newly created table records
select * from EMP_Ids;

describe employee2_backup;

describe employee2;

-- create new table and selecting some records from an existing table
CREATE TABLE IT_employees AS SELECT * from employee2 where dept='It';
select * from IT_employees; 

-- copy the structure of table
create table Employee2_structure select * from employee2 where 1=0;

-- checking the structure
select * from Employee2_structure;

-- approach 2 for copying  the structure of table
create table Employee2_structure1 select * from employee2;

-- to delete all records from table
truncate table Employee2_structure1;

select count(*) from Employee2_structure1;

-- computed column/derived column- A column value which is derived from existed column values
create table  orders(
id int auto_increment,
price int unsigned not null ,
quantity int unsigned not null,
total_price int generated always as (price * quantity) stored,
primary key(id)
);

-- inserting values for price and quantity
insert into orders(Price,quantity)
values(10,2),(20,3),(19,6);
 --  selecr records in orders table
 select * from orders;
 
 -- 
 create table operatorstable(
 val1 int,
 val2 int,
 totalsum int generated always as(val1+val2) stored,
 totalsub int generated always as(val1-val2) stored,
 totalmul int generated always as(val1*val2) stored,
 totaldiv int generated always as(val1/val2) stored,
 totalmod int generated always as(val1%val2) stored);
 
 insert into operatorstable(val1,val2)values(10,2),(22,5),(22,3);
 -- totalexp int generated always as(val1**val2) stored
 select * from operatorstable;

 
-- adding new column to orders table
alter table orders
add summ_to_numbers int generated always as (price+ quantity) stored;


-- updating record
select * from employee2;

alter table employee2 add yearly_salary int generated always as(salary*12);
select * from employee2;

-- Increase IT dept salary to 2000
-- syntax: update table_name set col_name=value/expression where condition;
-- desable the safe mode for updates
SET SQL_SAFE_UPDATES=0;
update employee2 set salary=salary+2000 where dept="IT";

-- selecting the It dept records
select * from employee2 where dept='it';

update employee2 set yearly_salary=45000 where name="siri";
-- Error Code: 3105. The value specified for generated column 'yearly_salary' in table 'employee2' is not allowed.	0.000 sec

-- delete records
-- syntax: DELETE FROM TABLE_NAME  WHERE CONDITION;
-- delete records where salary  is lesser than 30000
delete from employee2 where salary<35000;

select * from employee2;

set autocommit=0;

-- delete records of sales dept whose salary is more than 40000
delete from employee2 where dept='sales' and salary>40000;
commit;

-- delete siri record
delete from employee2 where name="seenu";
select * from employee2;