create table Account(Acc_no number(3),Acc_name char(30),Acc_dob date,Acc_op_date date,Acc_balance number(11,2),Acc_type char(1),Acc_status char(1),Acc_chk_flag number(1),Acc_gender char(1));


insert into Account values(&Acc_no,'&Acc_name','&Acc_dob','&Acc_op_date',&Acc_balance,'&Acc_type','&Acc_status',&Acc_chk_flag,'&Acc_gender');

insert into Account values(1,'Samir','10-May-1975','10-May-1996',530000,'S','O',1,'M','101 Sunrise Avenue','Mumbai');
insert into Account values(2,'Dipen','15-Jan-1970','25-Jan-1999',149333,'S','O',1,'M','202 Lakeview Street','Ahmedabad');
insert into Account values(3,'Sonali','12-Dec-1969','20-Dec-1995',13030333,'C','O',1,'F','303 Greenfield Road','Surat');
insert into Account values(4,'Ratri','18-Feb-1978','23-Jan-1999',4000,'C','O',1,'F','404 Blossom Lane','Delhi');
insert into Account values(5,'Dharmi','15-Jan-1975','30-Dec-1998',-3000,'S','C',1,'F','505 Hilltop Drive','Bhavnagar');
insert into Account values(6,'Bhavna','12-Dec-1979','28-Jan-2001',200000,'C','C',0,'F','606 Riverwalk Blvd','Surat');
insert into Account values(7,'Pratik','12-Dec-1950','19-Jan-2003',8000000,'S','O',1,'M','707 Heritage Square','Ahmedabad');
insert into Account values(8,'Jayesh','29-Jan-1985','20-Dec-2005',80000,'S','O',1,'M','808 Garden Estate','Delhi');
insert into Account values(9,'Pratham','23-Oct-1975','21-Dec-2004',45000,'C','C',0,'M','909 Ocean Heights','Mumbai');
insert into Account values(10,'Disha','28-Mar-1974','21-Jan-2003',30000000,'S','O',1,'F','1001 Skyline Tower','Bhavnagar');
insert into Account values(11,'Johan','15-Feb-1980','10-Jan-2010',75000,'S','O',1,'M','Main Street','Mumbai');
insert into Account values(12,'Ronaldo','05-Jun-1985','12-Dec-2012',125000,'C','O',1,'M','Park Avenue','Delhi');