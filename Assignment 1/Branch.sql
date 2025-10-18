create table branch(Branch_no number(3),Branch_name varchar2(30),Branch_add varchar2(50),Branch_city char(20));


insert into branch values(&Branch_no,'&Branch_name','&Branch_add','&Branch_city');



insert into branch values(1,'Sardarnagar','Sardarnagar','Bhavnagar');
insert into branch values(2,'Vidhyanagar','Vidhyanagar','Bhavnagar');
insert into branch values(3,'Paldi','Paldi','Ahmedabad');
insert into branch values(4,'Bapunagar','Bapunagar','Ahmedabad');
insert into branch values(5,'Borivali','Borivali','Mumbai');
