create table department(dept_id number(3) primary key,
dname varchar2(20) not null,
dept_loc varchar2(20) not null
); 

insert into department values (&dept_id,'&dname','&dept_loc');

insert into department values (101, 'Human Resources', 'Mumbai');
insert into department values (102, 'Information Technology', 'Bengaluru');
insert into department values (103, 'Finance', 'Delhi');
insert into department values (104, 'Sales', 'Chennai');
insert into department values (105, 'Marketing', 'Pune');
