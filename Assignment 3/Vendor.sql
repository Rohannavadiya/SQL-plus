CREATE TABLE vendor(ven_code NUMBER(3) PRIMARY KEY,
name VARCHAR2(30) NOT NULL,
address VARCHAR2(50),
city VARCHAR2(20),
pincode NUMBER(6),
phoneno CHAR(15)
);

insert into vendor values(&ven_code,'&name','&addres','&city',&pincode,'&phoneno');

insert into vendor values(1,'Shah and shah','Bapunagar','Ahmedbad',453423,079-8967456);
insert into vendor values(2,'Lok-shakti','Hill drive','Bhavnagar',453532,9809807091);
insert into vendor values(3,'Deep book stall','Race-cross','Rajkot',323434,8978674560);
insert into vendor values(4,'Rangoli book stall','Paldi','Ahmedabad',345678,7898456783);
insert into vendor values(5,'Atul book stall','Sardarnagar','Bhavnagar',364001,9898674523);