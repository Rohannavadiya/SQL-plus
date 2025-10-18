create table student1(rollno number(4) primary key,
sname varchar2(20) not null,
gender char(1) check(gender in('M','F')),
course varchar2(10) check(course in('BCA','BBA','BSC.IT'))
);

insert into student1 values (&rollno,'&name','&gender','&course');

insert into student1 values (1001, 'Amit Kumar', 'M', 'BCA');
insert into student1 values (1002, 'Ravi Sharma', 'M', 'BBA');
insert into student1 values (1003, 'Priya Singh', 'F', 'BSC.IT');
insert into student1 values (1004, 'Neha Gupta', 'F', 'BCA');
insert into student1 values (1005, 'Suresh Yadav', 'M', 'BBA');
insert into student1 values (1006, 'Pooja Verma', 'F', 'BSC.IT');
insert into student1 values (1007, 'Arjun Patel', 'M', 'BCA');
insert into student1 values (1008, 'Sneha Joshi', 'F', 'BBA');
insert into student1 values (1009, 'Vikas Mehra', 'M', 'BSC.IT');
insert into student1 values (1010, 'Kiran Rao', 'F', 'BCA');
