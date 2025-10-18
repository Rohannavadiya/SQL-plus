create table transaction(Acc_no number(3),Acc_tran_date date,Acc_tran_amount number(10,2),Branch_no number(3));


insert into transaction values(&Acc_no,'&Acc_tran_date',&Acc_tran_amount,&Branch_no);



insert into transaction values(1,'12-DEC-2005',5000,1);
insert into transaction values(1,'5-JAN-2006',70000,2);
insert into transaction values(1,'7-FEB-2006',-6000,1);
insert into transaction values(2,'23-DEC-2004',15000,2);
insert into transaction values(2,'12-JAN-2005',6000,3);
insert into transaction values(2,'12-JAN-2005',-3000,2);
insert into transaction values(3,'15-JAN-2005',40000,2);
insert into transaction values(4,'20-FEB-1999',50000,2);
insert into transaction values(5,'12-JAN-1999',40000,2);
insert into transaction values(5,'12-DEC-2003',-3400,3);
insert into transaction values(5,'23-DEC-2004',5000,3);
insert into transaction values(5,'14-DEC-2005',-4000,5);
