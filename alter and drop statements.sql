create database studentsdb;
use studentsdb;
create table students(
studentid int auto_increment primary key,
firstname varchar(50),
lastname varchar(50),
birthdate date,
gender varchar(10));

create table courses(
courseid int auto_increment primary key,
coursename varchar(50),
credits int);

create table enrollment(
enrollment int auto_increment primary key,
studentid int,
courseid int,
enrollmentdate date,
foreign key (studentid) references students(studentid),
foreign key (courseid) references courses(courseid));

insert into students(firstname,lastname,birthdate,gender)
values
('dharshini','ayyappan','2007-04-15','female'),
('bharathi','ayyappan','2004-03-23','female'),
('yuvan','raj','2003-12-12','male'),
('james','with','2005-03-24','male'),
('emma','george','1974-10-23','female');

insert into courses(coursename,credits)
values
('mathematics','3'),
('computer science',4),
('bio',3),
('chem',4),
('phy',4),
('literature',5),
('geo',4);

insert into enrollment(studentid,courseid,enrollmentdate)
values
(1,1,'2021-08-20'),
(1,2,'2021-08-20'),
(2,1,'2021-08-20'),
(2,3,'2021-08-20');

select * from students;

select * from courses;

select firstname,lastname from students;

select studentid,courseid from enrollment; 

alter table students
drop birthdate;