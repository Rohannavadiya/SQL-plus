Table Name : Account 
Acc_no   Name	  Dob	        Op_date	      Balance	   Type	  Status	Chk_Flag	Gender
1	     Samir	  10-May-1975	10-May-1996	  5,30,000	   S	  O			1			M
2	     Dipen	  15-Jan-1970	25-Jan-1999	  1,49,333	   S	  O			1			M
3	     Sonali	  12-Dec-1969	20-Dec-1995	  1,30,30,333  C	  O			1			F
4	     Ratri	  18-Feb-1978	23-Jan-1999	  4,000	       C	  O			1			F
5	     Dharmi	  15-Jan-1975	30-Dec-1998	  -3,000	   S	  C			1			F
6	     Bhavna	  12-Dec-1979	28-Jan-2001	  2,00,000	   C	  C			0			F
7	     Pratik	  12-Dec-1950	19-Jan-2003	  80,000,00	   S	  O			1			M
8	     Jayesh	  29-Jan-1985	20-Dec-2005	  80,000	   S	  O			1			M
9	     Pratham  23-Oct-1975	21-Dec-2004	  45,000	   C	  C			0			M
10	     Disha	  28-Mar-1974	21-Jan-2003	  3,00,000,00  S	  O			1			F

Table Name : Transaction 
Acc_no	Acc_tran_date	Acc_tran_amount	  Branch_no
1		12-DEC-2005		5000			  1
1		5-JAN-2006		70000			  2
1		7-FEB-2006		-6000			  1
2		23-DEC-2004		15000			  2
2		12-JAN-2005		6000			  3
2		12-JAN-2005		-3000			  2
3		15-JAN-2005		40000			  2
4		20-FEB-1999		50000			  2
5		12-JAN-1999		40000			  2
5		12-DEC-2003		-3400			  3
5		23-DEC-2004		5000			  3
5		14-DEC-2005		-4000			  5

Table Name : Branch
Branch_no	Branch_Name	   Branch_add	  Branch_city
1			Sardarnagar	   Sardarnagar	  Bhavnagar
2			Vidhyanagar	   Vidhyanagar	  Bhavnagar
3			Paldi	       Paldi		  Ahmedabad
4			Bapunagar	   Bapunagar	  Ahmedabad
5			Borivali	   Borivali		  Mumbai

1. Write command to create above tables. 
Ans.
	SQL> create table Account(Acc_no number(3),Acc_name char(30),Acc_dob date,Acc_op_date date,Acc_balance number(11,2),Acc_type char(1),Acc_status char(1),Acc_chk_flag number(1),Acc_gender char(1));
	SQL> create table transaction(Acc_no number(3),Acc_tran_date date,Acc_tran_amount number(10,2),Branch_no number(3));
	SQL> create table branch(Branch_no number(3),Branch_name varchar2(30),Branch_add varchar2(50),Branch_city char(20));

2. Insert Data into tables.
Ans.
		-- Dynamic insert
		
	SQL> insert into Account values(&Acc_no,'&Acc_name','&Acc_dob','&Acc_op_date',&Acc_balance,'&Acc_type','&Acc_status',&Acc_chk_flag,'&Acc_gender');
	SQL> insert into transaction values(&Acc_no,'&Acc_tran_date',&Acc_tran_amount,&Branch_no);
	SQL> insert into branch values(&Branch_no,'&Branch_name','&Branch_add','&Branch_city'); 
		
		-- Static insert
		
		Table Name : Account 
	SQL> insert into Account values(1,'Samir','10-May-1975','10-May-1996',530000,'S','O',1,'M','101 Sunrise Avenue','Mumbai');
	SQL> insert into Account values(2,'Dipen','15-Jan-1970','25-Jan-1999',149333,'S','O',1,'M','202 Lakeview Street','Ahmedabad');
	SQL> insert into Account values(3,'Sonali','12-Dec-1969','20-Dec-1995',13030333,'C','O',1,'F','303 Greenfield Road','Surat');
	SQL> insert into Account values(4,'Ratri','18-Feb-1978','23-Jan-1999',4000,'C','O',1,'F','404 Blossom Lane','Delhi');
	SQL> insert into Account values(5,'Dharmi','15-Jan-1975','30-Dec-1998',-3000,'S','C',1,'F','505 Hilltop Drive','Bhavnagar');
	SQL> insert into Account values(6,'Bhavna','12-Dec-1979','28-Jan-2001',200000,'C','C',0,'F','606 Riverwalk Blvd','Surat');
	SQL> insert into Account values(7,'Pratik','12-Dec-1950','19-Jan-2003',8000000,'S','O',1,'M','707 Heritage Square','Ahmedabad');
	SQL> insert into Account values(8,'Jayesh','29-Jan-1985','20-Dec-2005',80000,'S','O',1,'M','808 Garden Estate','Delhi');
	SQL> insert into Account values(9,'Pratham','23-Oct-1975','21-Dec-2004',45000,'C','C',0,'M','909 Ocean Heights','Mumbai');
	SQL> insert into Account values(10,'Disha','28-Mar-1974','21-Jan-2003',30000000,'S','O',1,'F','1001 Skyline Tower','Bhavnagar');
	SQL> insert into Account values(11,'Johan','15-Feb-1980','10-Jan-2010',75000,'S','O',1,'M','Main Street','Mumbai');
	SQL> insert into Account values(12,'Ronaldo','05-Jun-1985','12-Dec-2012',125000,'C','O',1,'M','Park Avenue','Delhi');

		Table Name : Transaction 
	SQL> insert into transaction values(1,'12-DEC-2005',5000,1);
	SQL> insert into transaction values(1,'5-JAN-2006',70000,2);
	SQL> insert into transaction values(1,'7-FEB-2006',-6000,1);
	SQL> insert into transaction values(2,'23-DEC-2004',15000,2);
	SQL> insert into transaction values(2,'12-JAN-2005',6000,3);
	SQL> insert into transaction values(2,'12-JAN-2005',-3000,2);
	SQL> insert into transaction values(3,'15-JAN-2005',40000,2);
	SQL> insert into transaction values(4,'20-FEB-1999',50000,2);
	SQL> insert into transaction values(5,'12-JAN-1999',40000,2);
	SQL> insert into transaction values(5,'12-DEC-2003',-3400,3);
	SQL> insert into transaction values(5,'23-DEC-2004',5000,3);
	SQL> insert into transaction values(5,'14-DEC-2005',-4000,5);

		Table Name : Branch
	SQL> insert into branch values(1,'Sardarnagar','Sardarnagar','Bhavnagar');
	SQL> insert into branch values(2,'Vidhyanagar','Vidhyanagar','Bhavnagar');
	SQL> insert into branch values(3,'Paldi','Paldi','Ahmedabad');
	SQL> insert into branch values(4,'Bapunagar','Bapunagar','Ahmedabad');
	SQL> insert into branch values(5,'Borivali','Borivali','Mumbai');

3. Display all information of all account holder
Ans:
 	SQL> select * from account;

4. Display Name and Birth Date of all account holders
Ans: 
	SQL> select acc_name, acc_dob from account;

5. Display Name and Balance of all current account holders
Ans: 
	SQL> select acc_name, acc_balance from account where acc_type='C';

6. Display Name and Balance of all account holders
Ans:
 	SQL> select acc_name, acc_balance from account;

7. Display information of Closed accounts in ascending order of Name
Ans: 
	SQL> select * from account where acc_status='C' order by acc_name asc;

8. Display Name of account holders who have a check book
Ans:
 	SQL> select acc_name from account where acc_chk_flag=1;

9. Display information of female account holders
Ans:
 	SQL> select * from account where acc_gender='F';

10. Display information of female account holders who opened their account before 1999
Ans:
 	SQL> select * from account where acc_gender='F' and acc_op_date<'01-Jan-1999';

11. Display names of all account holders in upper case
Ans:
 	SQL> select upper(acc_name) "account holder name in upper case" from account;

12. Display names of all account holders in proper case and in descending order of birth date
Ans:
 	SQL> select initcap(acc_name) from account order by acc_dob desc;

13. Display name of account holders who opened their account in ‘January’
Ans:
 	SQL> select acc_name from account where acc_op_date like '%JAN%';

14. Display all information of current account holders in ascending order of account number
Ans:
 	SQL> select * from account where acc_type='C' order by acc_no asc;

15. Display information of account holders whose balance is negative
Ans: 
	SQL> select * from account where acc_balance<0;

16. Display total number of male and female account holders
Ans:
 	SQL> select acc_gender, count(acc_gender) "Gender and Total of Account holder" from account group by acc_gender;

17. Display total current accounts
Ans:
 	SQL> select count(acc_type) "Total Current Account" from account where acc_type='C';

18. Display total male current accounts
Ans:
 	SQL> select count(acc_type) "Total Male Current Account" from account where acc_type='C' and acc_gender='M';

19. Display Name and Birth year of account holders who have a check book
Ans:
 	SQL> select acc_name, acc_dob from account where acc_chk_flag=1;

20. Display Name and Status of account holders whose account opening is in January
Ans:
 	SQL> select acc_name, acc_status from account where acc_op_date like '%JAN%';

21. Display Name of account holders whose balance is less than 50,000
Ans:
 	SQL> select acc_name from account where acc_balance<50000;

22. Display Name and Age of account holders as on today
Ans: 
	SQL> select acc_name, FLOOR(MONTHS_BETWEEN(SYSDATE, acc_dob)/12) as age from account;

23. Display names of account holders whose name starts with ‘S’
Ans: 
	SQL> select acc_name from account where acc_name like 'S%';

24. Display information of male account holders whose age is greater than 25
Ans: 
	SQL> select * from account where acc_gender='M' and FLOOR(MONTHS_BETWEEN(SYSDATE, acc_dob)/12)>25;

25. Display total number of account holders
Ans: 
	SQL> select count(acc_name) "Total number of account holder" from account;

26. Display name of account holder whose balance is maximum
Ans:
 	SQL> select acc_name from account where acc_balance=(select max(acc_balance) from account);

27. Display name of account holders
Ans:
 	SQL> select acc_name from account;

28. Display name of account holders whose balance is between 50001 and 99999
Ans: 
	SQL> select acc_name from account where acc_balance between 50001 and 99999;

29. Display information of closed accounts
Ans: 
	SQL> select * from account where acc_status='C';

30. Display information of accounts opened in December
Ans: 
	SQL> select * from account where acc_op_date like '%DEC%';

31. Display maximum balance amount
Ans: 
	SQL> select max(acc_balance) from account;

32. Display minimum balance amount
Ans: 
	SQL> select min(acc_balance) from account;

33. Display first three characters of account holder names
Ans: 
	SQL> select substr(acc_name, 1, 3) from account;

34. Display last three characters of account holder names
Ans:
 	SQL> select substr(trim(acc_name), -3) from account;

35. Display information of account holders whose name length is more than 5 characters
Ans: 
	SQL> select * from account where length(trim(acc_name))>5;

36. Display information of account holders whose name contains letter ‘d’
Ans: 
	SQL> select * from account where lower(acc_name) like '%d%';

37. Rename account table to acc_master
Ans: 
	SQL> rename account to acc_master;

38. Add address and city columns to acc_master
Ans: 
	SQL> alter table acc_master add(address varchar2(30), city varchar2(30));

39. Display account information of Bhavnagar city in uppercase
Ans: 
	SQL> select Acc_no, upper(Acc_name), Acc_dob, Acc_op_date, Acc_balance, upper(Acc_type), upper(Acc_status), Acc_chk_flag, upper(Acc_gender), upper(acc_address), upper(acc_city) from acc_master where acc_city='Bhavnagar';

40. Update address of all account holders to uppercase
Ans: 
	SQL> update acc_master set acc_address=upper(acc_address);

41. Delete account where name is Jayesh
Ans:
 	SQL> delete from acc_master where acc_name='Jayesh';

42. Add 5% interest to balance of all account holders
Ans: 
	SQL> update acc_master set acc_balance=acc_balance+(acc_balance*0.05);

43. Delete all closed accounts
Ans:
 	SQL> delete from acc_master where acc_status='C';

44. Insert new account information
Ans:
 	SQL> insert into acc_master values(&Acc_no,'&Acc_name','&Acc_dob','&Acc_op_date',&Acc_balance,'&Acc_type','&Acc_status',&Acc_chk_flag,'&Acc_gender','&acc_address','&acc_city');

45. Display all account information ordered by balance ascending
Ans: 
	SQL> select * from acc_master order by acc_balance asc;

46. Display accounts where age is 25
Ans: 
	SQL> select * from acc_master where floor(MONTHS_BETWEEN(SYSDATE,acc_dob)/12)=25;

47. Display male account holders with open status and saving type
Ans: 
	SQL> select * from acc_master where acc_gender='M' and acc_status='O' and acc_type='S';

48. Deduct Rs.100 from balance where balance is greater than 50000
Ans: 
	SQL> update acc_master set acc_balance=acc_balance-100 where acc_balance>50000;

49. Deduct Rs.200 from account holders having check book
Ans: 
	SQL> update acc_master set acc_balance=acc_balance-200 where acc_chk_flag=1;

50. Display name of account holder whose balance is minimum
Ans:
 	SQL> select acc_name from acc_master where acc_balance=(select min(acc_balance) from acc_master);