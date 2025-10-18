create table works(empno varchar2(4) references employee1(empno),
compno references company(compno),
salary number(10)
);

insert into works values ('&empno','&compno',&salary);

insert into works values ('E001','C001',40000);
insert into works values ('E002','C002',30000);
insert into works values ('E003','C001',35000);
insert into works values ('E004','C002',45000);
insert into works values ('E005','C003',30000);