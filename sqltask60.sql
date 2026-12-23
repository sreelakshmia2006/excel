create database student_task;
use student_task;
create table departments (dept_id int primary key,dept_name varchar(50));

create table students (student_id int primary key auto_increment,name varchar(50),department varchar(50),age int);

create table enrollments (enrollment_id int primary key auto_increment,student_id int,course varchar(50),fee decimal(10,2));

insert into departments values (1,"IT"),(2,"HR"),(3,"Sales");
insert into students (name,department,age)values("Arun","IT",22),("Meera","IT",21),("John","HR",23),("Diya","Sales",22);
insert into enrollments (student_id,course,fee)values(1,"Python",30000),(1,"SQL",25000),(2,"Power BI",40000),(3,"Excel",20000),(3,"Python",35000),(4,"SQL",15000);

select * from students;
select * from departments;
select * from enrollments;

delimiter //
create procedure insert_student(in p_name varchar(50),in p_department varchar(50),in p_age int)
begin
insert into students (name,department,age)values(p_name,p_department,p_age);
end //
delimiter ;


start transaction;
call insert_student("Anu","IT",22);
savepoint sp1;
call insert_student("Rahul","HR",23);
rollback  to sp1;
commit;

select * from students;



