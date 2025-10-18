CREATE TABLE student(rollno CHAR(7) PRIMARY KEY,
name VARCHAR2(30) NOT NULL,
address VARCHAR2(50),
city VARCHAR2(20),
pincode NUMBER(6),
phoneno CHAR(15),
gender CHAR(1) CHECK (gender IN('m','f')),
dob DATE NOT NULL,
max_book NUMBER(2) CHECK (max_book>0),
status NUMBER(1) CHECK (status IN(1,0))
); 

insert into student values('&rollno','&name','&address','&city',&pincode,'&phoneno','&gender','&dob',&max_book,&status);

insert into student values('0910001','kamal','sardarnagar','bhavnagar',364001,'9292944491','m','27-feb-74',1,0);
insert into student values('0910002','dharmi','subhasnagar','bhavnagar',364001,'0278-2578888','f','15-dec-73',2,0);
insert into student values('1011001','manan','subhasnagar','bhavnagar',364001,'9429412345','m','23-dec-80',1,0);
insert into student values('1011002','mit','subhasnagar','bhavnagar',364001,'9949392929','m','12-feb-79',2,0);
insert into student values('1011003','mitva','gayatrinagar','bhavnagar',364001,'9327757560','f','12-jan-89',2,0);
insert into student values('1011005','bhavik','paldi','ahmedabad',400201,'079-26978212','m','31-jan-89',1,1);
insert into student values('1011006','disha','indiracircle','rajkot',456789,'9897867908','f','16-jan-88',3,0);
insert into student values('0910007','pratik','bapunagar','ahmedabad',475747,'8978675612','m','24-mar-87',2,0);
insert into student values('0901019','jaydip','uni. road','rajkot',432145,NULL,'m','12-dec-72',4,0);
insert into student values('0910060','rajesh','bapunagar','ahmedabad',344534,'5423678901','m','23-mar-81',3,1);