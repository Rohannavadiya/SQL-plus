CREATE TABLE book(accno NUMBER(5) PRIMARY KEY,
title VARCHAR2(50) NOT NULL,
author VARCHAR2(30) NOT NULL,
pub_code NUMBER(3) REFERENCES publisher(pub_code),
ven_code NUMBER(3) REFERENCES vendor(ven_code),
price NUMBER(10,2),
pages NUMBER(4),
status NUMBER(1) CHECK (status IN(1,2,0)),
language VARCHAR2(10)
);

insert into book values(&accno,'&title','&author',&pub_code,&ven_code,&price,&pages,&status,'&language');

insert into book values(1,'Progrmming in C','M. R. Shah',1,1,200.00,180,1,'English');
insert into book values(2,'FoxPro 2.6','K.U. Jain',2,2,350.00,230,1,'English');
insert into book values(3,'Visual FoxPro','K.U. Jain',4,2,180.00,120,2,'English');
insert into book values(4,'DTP','R.N.Chavda',3,3,190.00,200,1,'Gujrati');
insert into book values(5,'Page Maker 7.0','R.N.Chavda',2,4,430.00,230,1,'English');
insert into book values(6,'Data warehousing','K.U. Jain',4,1,425.,345,2,'English');
insert into book values(7,'DBMS','K.U. Jain',5,2,350.00,245,1,'English');
insert into book values(8,'C++ programming','A.M. Sheth',6,2,430.00,344,1,'English');
insert into book values(9,'Networking','A.M. Sheth',3,5,250.00,220,1,'Gujrati');
insert into book values(10,'Networking','R.K. Shah',7,5,345.00,310,2,'Hindi');
insert into book values(11,'Java','V.H. Mehta',2,1,300.00,230,2,'English');
insert into book values(12,'J2ME','V.H. Mehta',4,1,543.00,323,1,'English');
insert into book values(13,'Mobil Technology','V.K. Rathod',3,3,650.00,450,1,'Hindi');
insert into book values(14,'Mobile Programming','V.K. Rathod',2,4,315.00,200,1,'English');
insert into book values(15,'VB.Net','M. R. Shah',1,5,230.00,190,2,'English');
insert into book values(16,'VB.NET','K.U. Jain',2,3,255.00,322,0,'English');
insert into book values(17,'C#.NET','A.M. Sheth',4,3,365.00,234,2,'English');
insert into book values(18,'Linux','R.N.Chavda',5,3,99.00,80,2,'Gujrati');
insert into book values(19,'Unix','R.N.Chavda',3,3,195.00,320,1,'English');
insert into book values(20,'DTP','R.K. Shah',3,2,210.00,342,1,'English');