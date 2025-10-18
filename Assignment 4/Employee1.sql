create table employee1(empno varchar2(4) primary key,
name varchar2(20) not null,
dob date check(to_char(dob,'YYYY')>='1970'),
city varchar2(30)
);

insert into employee1 values ('&empno','&name','&DOB','&city');

insert into employee1 values ('E001','RADHA','27-APR-1974','BHAVNAGAR');
insert into employee1 values ('E002','RITA','10-JAN-1980','RAJKOT');
insert into employee1 values ('E003','ROMA','10-APR-1979','SURAT');
insert into employee1 values ('E004','NILESH','28-FEB-1976','RAJKOT');
insert into employee1 values ('E005','PARIDHA','05-OCT-1985','JUNAGADH');