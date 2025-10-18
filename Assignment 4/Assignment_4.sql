Table: Student & Exam

Create Table
    SQL> create table student1(rollno number(4) primary key, sname varchar2(20) not null,gender char(1) check(gender in('M','F')), course varchar2(10) check(course in('BCA','BBA','BSC.IT')));
    SQL> create table exam1(rollno number(4) references student1(rollno),paperno number(4) check(paperno between 101 and 103),marks number(3) check(marks>0));

Insert Data in Table
	SQL> insert into student1 values (&rollno,'&name','&gender','&course');
	SQL> insert into exam1 values (&rollno,&paperno,&marks);

1.	Display Detail of all students.
Ans.
	SQL> select * from student1;

2.	Display Student name,gender and marks of all students.
Ans.
    SQL> select s.sname,s.gender,e.marks from student1 s,exam1 e where s.rollno=e.rollno;

3.	Display Detail of all student who are studying BBA.
Ans.
	SQL> select * from student1 where course='BBA';

4.	Display student’s name in Proper case.
Ans.
	SQL> select initcap(sname) as Name_in_proper_case from student1;

5.	Display first three characters of student’s name.
Ans.
	SQL> select substr(sname,1,3) as First_three_character from student1;

6.	Display details of students who have not give exam.
Ans.
    SQL> select * from student1 where rollno not in (select rollno from exam1);

7.	Display Total marks in each Paper.
Ans.
    SQL> select e.paperno,sum(e.marks) as Total_marks from student1 s,exam1 e where e.rollno=s.rollno group by e.paperno;

8.	Display name of students who has highest marks in paper on 101.
Ans.
    SQL> select s.sname from student1 s,exam1 e where s.rollno=e.rollno and e.marks=(select max(marks) from exam1 where paperno=101);

9.	Count Total number of male and female students.
Ans.
    SQL> select (count(case when gender='M' then 1 end)) as Male_student,(count(case when gender='F' then 1 end)) as Female_student from student1;

10.	Display detail of all students whose name contains 5 characters.
Ans.
	SQL> select * from student1 where length(trim(sname))>5;

Table: Bowler & Batsman

Create Table
SQL> create table bowler(name varchar2(20) not null,sname varchar2(20) not null,country varchar2(30) check(country in('INDIA','Australia','New Zealand')),wickets number(5) check(wickets>0));
SQL> create table batsman (name varchar2(20) not null,surname varchar2(20) not null,country varchar2(30) check(country in('INDIA','Australia','New Zealand')),
runs number(5) check(runs>0));

Insert Data in Table
	SQL> insert into bowler values ('&name','&sname','&country',&wickets);
	SQL> insert into batsmanvalues ('&name','&surname','&country',&runs);

1.Concate surname and Name of all Bowlers.
Ans.
	SQL> select concat(sname||' ',name) as Full_name from bowler;

2. Display Name of all Bowlers who have taken highest Wikets.
Ans.
    SQL> select name from bowler where wickets=(select max(wickets) from bowler);

3.Display maximum runs in each country.
Ans.
    SQL> select country,max(runs) as Max_runs from batsman group by country;

4. Display Name, surname, runs of each Batsman who have more than 100 runs.
Ans.
	SQL> select name,surname,runs from batsman where runs>100;

5. Display the count of players from country "INDIA" from both tables.
Ans.
    SQL> select count(bo.country||bt.country) from bowler bo,batsman bt where bo.country='INDIA' and bt.country='INDIA';

6. Display Batsman in Propercase.
Ans.
	SQL> select initcap(name) as Name_in_proper_case from batsman;

7. Convert name of all Bowler in upper case.
Ans.
	SQL> update bowler set name=upper(name);

8. Display structure of Both Tables.
Ans.
	SQL> desc bowler;
	SQL> desc batsman;

9. Display unique country name from both tables.
Ans.
	SQL> select country from bowler union select country from batsman;

10. Display Detail of all batsman in Ascending order of name.
Ans.
	SQL> select * from batsman order by name asc;

Table: Department & Employee

Create Table
SQL> create table department(dept_id number(3) primary key,dname varchar2(20) not null,dept_loc varchar2(20) not null);
SQL> create table employee(emp_id number(3) primary key,emp_name varchar2(20) not null,doj date,dob date,salary number(7) not null,dept_id number(3) references department(dept_id));

Insert Data in Table
	SQL> insert into department values (&dept_id,'&dname','&dept_loc');
	SQL> INSERT INTO employee VALUES (&emp_id, '&emp_name', '&DOJ', '&DOB',&salary,&dept_id);

1.	Display dept id and dept name of all department.
Ans.
	SQL> select dept_id,dname from department;

2.	Display records of Employees whose salary is greater than 25000.
Ans.
	SQL> select * from employee where salary>25000;

3.	 Display records of all Employees in ascending Order of their name.
Ans.
	SQL> select * from employee order by emp_name asc;

4.	Increase salary of all employees by 500.
Ans.
	SQL> update employee set salary=(salary+500);

5.	Display records of employees whose DOB is in month of October.
Ans.
	SQL> select * from employee where to_char(dob,'MON')='OCT';

6.	Display age of all employees as on today.
Ans.
    SQL> select (floor(months_between(sysdate,dob)/12)) as Age from employee;

7.	Display detail of Employees who are working in Sales Department.
Ans.
    SQL> select * from employee where dept_id in (select dept_id from department where dname='Sales');

8.	Display name of Employee whose salary is Maximum.
Ans.
	SQL> select emp_name from employee where salary=(select max(salary) from employee);

9.	Display Detail of Employees who has 10 years of Experience.
Ans.
    SQL> select * from employee where (floor(months_between(sysdate,dob)/12))>10;

10.	Display Total Number of Employees in Each Department.
Ans.
    SQL> select d.dname,count(e.emp_name) as Total_employee from department d,employee e where d.dept_id=e.dept_id group by d.dname;

Table: Employee & Company & Works

Create Table
SQL> create table employee1(empno varchar2(4) primary key,name varchar2(20) not null,dob date check(to_char(dob,'YYYY')>='1970'),city varchar2(30));
SQL> create table company(compno varchar2(4) primary key,cname varchar2(20) not null,city varchar2(30));
SQL> create table works(empno varchar2(4) references employee1(empno), compno references company(compno),salary number(10));

Insert Data in Table
	SQL> insert into employee1 values ('&empno','&name','&DOB','&city');
	SQL> insert into company values ('&compno','&cname','&city');
	SQL> insert into works values ('&empno','&compno',&salary);

1.	List the Detail of employee work for gopal sales.
Ans.
    SQL> select * from employee1 where empno in (select empno from works where compno=(select compno from company where cname='Gopal Sales'));

2.	Give the name of employee who is gating maximum salary.
Ans.
    SQL> select e.name from employee1 e,works w where e.empno=w.empno and w.salary=(select max(salary) from works);

3.	List name and age of each employee.
Ans.
    SQL> select name,(floor(months_between(sysdate,dob)/12)) as Age from employee1;

4.	List employee name, dob and salary.
Ans.
    SQL> select e.name,e.dob,w.salary from employee1 e,works w where e.empno=w.empno;

5.	List the name of employee who born in April.
Ans.
	SQL> select name from employee1 where to_char(dob,'MON')='APR';

6.	List the detail of employee who is earning less than 40000.
Ans.
    SQL> select * from employee1 where empno in (select w.empno from employee1 e,works w where e.empno=w.empno and w.salary<40000);