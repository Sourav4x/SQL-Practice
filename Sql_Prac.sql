Create database college1;

use college;

create table student1 (
id int primary key,
name varchar(20),
age int not null
);

insert into student1 values(1,"sourav",21);

select * from student1;

SHOW DATABASES;
show tables;
Drop table student1;

create database xyz;
use xyz;

create table empolyee (
id int primary key,
name varchar(30),
salary int not null
);
insert into empolyee values(1,"adam",2500);

select * from empolyee; 
show databases;
use college; 
show tables;
drop table student;
create table student(
rollno int primary key,
name varchar(20),
marks int not null,
grade varchar(1),
city varchar(20)
);
insert into student values(101,"anil",78,"A","Pune");
insert into student values(102,"bhumika",93,"O","Mumbai");
insert into student values(103,"chetan",85,"E","Delhi");
insert into student values(104,"dhruv",96,"O","Delhi");
insert into student values(105,"emanuel",12,"F","Delhi");
insert into student values( 106,"farah",82,"E","Delhi");
select grade from student;
select name , marks,grade  from student;
select distinct city from student;
select * from student where marks>70;
select * from student where marks+10>101;
select * from student where marks=93 && marks>90;
select * from student where marks=93 OR marks>95 ;
select * from student where marks between 80 and 90;
select * from student where city in("Delhi");
 create view  view1 as
 select name from students ;
 select * from view1;
select * from student order by marks desc limit 3;
select * from student order by city asc;
select * from student order by marks desc;
select * from student where marks > 70 order by marks asc ;
select * from student order by marks desc limit 3;
select max(marks) from student;
select avg(marks) from student;
select count(rollno) from student;
select city from student group by city;
select city , count(rollno),grade from student group by city,grade;
select city ,name, count(rollno) from student group by city,name ;
select city ,avg(marks) from student group by city;
select city ,avg(marks) from  student group by city order by avg(marks) desc;
select grade, count(rollno) from student group by grade;
select count(name),city from student group by city having max(marks)>90;
insert into student values(107,"gian",97,"O","Kolkata");
select city from student
where grade="O"
group by city
having max(marks)>95
order by max(marks) asc;
set sql_safe_updates=0;
update student set grade="O" where grade="A";
select * from student;
select city,rollno from student where grade="A" and grade="O" group by city , rollno having max(marks)>70 order by max(marks) desc;
update student 
set grade="A"
where rollno="101";
update student
set marks=marks+1;
delete from student
where marks=13;  
create table dept(
id int primary key,
name varchar(20)
);
create table teacher(
id int primary key,
name varchar(20),
dept_id int,
foreign key (dept_id) references 
dept(id));
drop table orderdetails;
drop table orders;
drop table customers;
drop table products;
drop table departments;
alter table student
add column age int;
alter table student
drop column age;
alter table student
rename to students;
alter table students
rename to student;
select * from student;
alter table student 
change column rollno roll int ;
delete from student
where marks < 80;
drop table students;
create table students(
id int primary key,
name varchar(20)
);
insert into students(id,name) values
(101,"adam"),(102,"Bob"),(103,"caseyo");
create table course(
id int primary key,
course varchar(20)
);
insert into course(id,course) values(102,"english"),(105,"math"),(103,"science"),(107,"computer science");
select * from students;
select * from course;
select * from students 
inner join course 
on students.id=course.id;
select * 
from students 
inner join course
on students.id=course.id; 
select * 
from  students as s
left join course as c
on s.id=c.id;
select * 
from students as s 
right join course as c
on s.id=c.id;
select * 
from  students as s
left join course as c
on s.id=c.id
union
select * 
from students as s 
right join course as c
on s.id=c.id;
select * from students 
cross join course ;
select * 
from students as s
left join course as b
on s.id=b.id
where  b.id is null;
select * 
from students as s
right join course as b
on s.id=b.id
where s.id is null;
select name,marks from student where marks>(select avg(marks) from student);
DROP DATABASE college1;
create database sreshtha;
use sreshtha;
create table stud ( 
id int primary key, name varchar(20), marks int not null);
insert into stud (id, name, marks) values (1956, "Pallavi", 98),(1031, "Sourav", 32);
select * from stud;
select * from stud where marks > 90;

CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT CHECK (age > 0),
    city VARCHAR(50) CHECK (city IN ('Mumbai', 'Kolkata', 'Pune'))
);
INSERT INTO Students (name, age, city) VALUES
('Amit Sharma', 21, 'Mumbai'),
('Priya Das', 22, 'Kolkata'),
('Rohit Patil', 20, 'Pune');
select city,count(*) from Students group by city having city = 'Pune';
select city,count(*) from Students group by city
select max(age) from Students
