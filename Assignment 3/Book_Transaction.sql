CREATE TABLE book_transaction(tranid NUMBER(5) PRIMARY KEY,
accno NUMBER(5) REFERENCES book(accno),
rollno char(7) REFERENCES student(rollno),
iss_date DATE,
ret_date DATE
);

insert into book_transaction values(&tranid,&accno,'&rollno','&iss_date','&ret_date');

insert into book_transaction values(1,1,'0910001','12-dec-10','20-dec-10');
insert into book_transaction values(2,2,'0910002','15-dec-10','18-dec-10');
insert into book_transaction values(3,3,'1011001','15-dec-10','22-dec-10');
insert into book_transaction values(4,4,'1011002','16-dec-10','22-dec-10');
insert into book_transaction values(5,3,'1011003','23-dec-10','26-dec-10');
insert into book_transaction values(6,5,'1011005','23-dec-10','24-dec-10');
insert into book_transaction values(7,6,'1011006','23-dec-10','30-dec-10');
insert into book_transaction values(8,8,'0910007','23-dec-10','27-dec-10');
insert into book_transaction values(9,14,'0901019','23-dec-10','30-dec-10');
insert into book_transaction values(10,15,'0910060','23-dec-10','28-dec-10');
insert into book_transaction values(11,17,'0910001','23-dec-10','29-dec-10');
insert into book_transaction values(12,2,'0910002','23-dec-10','30-dec-10');
insert into book_transaction values(13,20,'1011001','12-JAN-11',NULL);
insert into book_transaction values(14,3,'1011002','18-JAN-11',NULL);
insert into book_transaction values(15,5,'1011003','22-JAN-11',NULL);
insert into book_transaction values(16,6,'1011005','25-JAN-11',NULL);
insert into book_transaction values(17,2,'1011006','12-FEB-11',NULL);
insert into book_transaction values(18,1,'0910007','20-FEB-11',NULL);
insert into book_transaction values(19,4,'0901019','22-FEB-11',NULL);
insert into book_transaction values(20,7,'0910060','23-FEB-11',NULL);
insert into book_transaction values(21,9,'0910002','22-MAR-11',NULL);
insert into book_transaction values(22,8,'1011002','25-MAR-11',NULL);
insert into book_transaction values(23,12,'1011003','27-MAR-11',NULL);
insert into book_transaction values(24,13,'0901019','27-MAR-11',NULL);
insert into book_transaction values(25,14,'0901019','12-APR-11',NULL);