--part1

create table employeess(
id int identity primary key,
firstname varchar(20),
lastname varchar(20),
salary decimal
)
--
INSERT INTO employeess (firstname, lastname, salary)
VALUES
('Sama', 'Hamza', 8000),
('Ali', 'Ahmed', 5500),
('Sara', 'Mohamed', 9500),
('Omar', 'Hassan', 4200),
('Mona', 'Khaled', 6700),
('Youssef', 'Ibrahim', 12000),
('Nour', 'Adel', 7300)
--
go
create procedure getallemployee
as
begin
 select *
 from employeess
end

exec getallemployee

go
create procedure gethhightsalary @minsalary decimal
as
begin
 select *
 from employeess
 where salary> @minsalary
 end

 exec gethhightsalary @minsalary =100 
 exec gethhightsalary @minsalary =5000 

 go
 create procedure addemp 
 @fisrtname varchar(20),@lastname varchar(20),@salary decimal
 as
 begin
 insert into employeess(firstname,lastname,salary)
 values(@fisrtname,@lastname,@salary)
 end

 exec addemp 'nuha','walid',9000

 exec getallemployee

 -------------------------------------
 --part2
 create table emplog(
 id int identity primary key,
 empid int,
 action varchar(20),
 actiondate datetime
 )

 go
 create trigger trg_afterinsert
 on employeess
 after insert
 as
 begin
  insert into emplog (empid,action,actiondate)
  select
   id,
   'employee added',
   getdate()
   from inserted
   end

INSERT INTO employeess (firstname, lastname, salary)
VALUES
('menna', 'ahmed', 9000)

select * 
from emplog