Table name: student
Rollno    Name    Address       City P      incode  Phoneno         Gender  Dob         Max_book    Status
0910001   Kamal   Sardarnagar   Bhavnagar   364001  9292944491      M       27-feb-74   1           0
0910002   Dharmi  Subhasnagar   Bhavnagar   364001  0278-2578888    F       15-dec-73   2   0
1011001   Manan   Subhasnagar   Bhavnagar   364001  9429412345      M       23-dec-80   1   0
1011002   Mit     Subhasnagar   Bhavnagar   364001  9949392929      M       12-feb-79   2   0
1011003   Mitva   Gayatrinagar  Bhavnagar   364001  9327757560      F       12-jan-89   2   0
1011005   Bhavik  Paldi         Ahmedabad   400201  079-26978212    M       31-jan-89   1   1
1011006   Disha   Indiracircle  Rajkot      456789  9897867908      F       16-jan-88   3   0
0910007   Pratik  Bapunagar     Ahmedabad   4757475 8978675612      M       24-03-87    2   0
0901019   Jaydip  Uni. Road     Rajkot      432145                  M       12-dec-72   4   0
0910060   Rajesh  Bapunagar     Ahmedabad   344534  5423678901      M       23-mar-81   3   1

	SQL> CREATE TABLE student(rollno CHAR(7) PRIMARY KEY,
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

Table name: vendor
Ven_code    Name                Address     City        Pincode     Phoneno
1           Shah & shah         Bapunagar   Ahmedbad    453423      079-8967456
2           Lok-shakti          Hill drive  Bhavnagar   453532      9809807091
3           Deep book stall     Race-cross  Rajkot      323434      8978674560
4           Rangoli book stall  Paldi       Ahmedabad   345678      7898456783
5           Atul book stall     Sardarnagar Bhavnagar   364001      9898674523

	SQL> CREATE TABLE vendor(ven_code NUMBER(3) PRIMARY KEY,
name VARCHAR2(30) NOT NULL,
address VARCHAR2(50),
city VARCHAR2(20),
pincode NUMBER(6),
phoneno CHAR(15)
);

Table name: publisher
Pub_code    Name                        Place
1           Nirav Prakashan             Ahmedabad
2           Sharda Prakashan            Rajkot
3           India book publication      Baroda
4           Tata book publication       Baroda
5           Bharat book publication     Rajkot
6           Star book publication       Ahmedabad
7           College book publication    Ahmedabad

	 SQL> CREATE TABLE publisher(pub_code NUMBER(3) PRIMARY KEY,
name VARCHAR2(30) NOT NULL,
place VARCHAR2(50)
);

Table name: book
Accno   Title               Author          Pub_code    Ven_code    Price   pages   Status  Language
1       Progrmming in       C M. R. Shah    1           1           200.00  180     1       English
2       FoxPro 2.6          K.U. Jain       2           2           350.00  230     1       English
3       Visual FoxPro       K.U. Jain       4           2           180.00  120     2       English
4       DTP                 R.N.Chavda      3           3           190.00  200     1       Gujrati
5       Page Maker 7.0      R.N.Chavda      2           4           430.00  230     1       English
6       Data warehousing    K.U. Jain       4           1           425.00  345     2       English
7       DBMS                K.U. Jain       5           2           350.00  245     1       English
8       C++ programming     A.M. Sheth      6           2           430.00  344     1       English
9       Networking          A.M. Sheth      3           5           250.00  220     1       Gujrati
10      Networking          R.K. Shah       7           5           345.00  310     2       Hindi
11      Java                V.H. Mehta      2           1           300.00  230     2       English
12      J2ME                V.H. Mehta      4           1           543.00  323     1       English
13      Mobil Technology    V.K. Rathod     3           3           650.00  450     1       Hindi
14      Mobile Programming  V.K. Rathod     2           4           315.00  200     1        English
15      VB.Net              M. R. Shah      1           5           230.00  190     2       English
16      VB.NET              K.U. Jain       2           3           255.00  322     0        English
17      C#.NET              A.M. Sheth      4           3           365.00  234     2       English
18      Linux               R.N.Chavda      5           3           99.00   80      2       Gujrati
19      Unix                R.N.Chavda      3           3           195.00  320     1       English
20      DTP                 R.K. Shah       3           2           210.00  342     1       English

	SQL> CREATE TABLE book(accno NUMBER(5) PRIMARY KEY,
title VARCHAR2(50) NOT NULL,
author VARCHAR2(30) NOT NULL,
pub_code NUMBER(3) REFERENCES publisher(pub_code),
ven_code NUMBER(3) REFERENCES vendor(ven_code),
price NUMBER(10,2),
pages NUMBER(4),
status NUMBER(1) CHECK (status IN(1,2,0)),
language VARCHAR2(10)
);

Table name: book_transaction 
TranID  ACCNO   Rollno  Issue_Date  Return_date
1       1       0910001 12-dec-10   20-dec-10
2       2       0910002 15-dec-10   18-dec-10
3       3       1011001 15-dec-10   22-dec-10
4       4       1011002 16-dec-10   22-dec-10
5       3       1011003 23-dec-10   26-dec-10
6       5       1011005 23-dec-10   24-dec-10
7       6       1011006 23-dec-10   30-dec-10
8       8       0910007 23-dec-10   27-dec-10
9       14      0901019 23-dec-10   30-dec-10
10      15      0910060 23-dec-10   28-dec-10
11      17      0910001 23-dec-10   29-dec-10
12      2       0910002 23-dec-10   30-dec-10
13      20      1011001 12-JAN-11
14      3       1011002 18-JAN-11
15      5       1011003 22-JAN-11
16      6       1011005 25-JAN-11
17      2       1011006 12-FEB-11
18      1       0910007 20-FEB-11
19      4       0901019 22-FEB-11
20      7       0910060 23-FEB-11
21      9       0910002 22-MAR-11
22      8       1011002 25-MAR-11
23      12      1011003 27-MAR-11
24      13      0901019 27-MAR-11
25      14      0901019 12-APR-11

SQL> CREATE TABLE book_transaction(tranid NUMBER(5) PRIMARY KEY,
accno NUMBER(5) REFERENCES book(accno),
rollno char(7) REFERENCES student(rollno),
iss_date DATE,
ret_date DATE
);

Query to Insert Data in Table

Table name: student
        --Dynamic insert
SQL> insert into student values('&rollno','&name','&address','&city',&pincode,'&phoneno','&gender','&dob',&max_book,&status);

        --Static insert
SQL> insert into student values('0910001','kamal','sardarnagar','bhavnagar',364001,'9292944491','m','27-feb-74',1,0);
SQL> insert into student values('0910002','dharmi','subhasnagar','bhavnagar',364001,'0278-2578888','f','15-dec-73',2,0);
SQL> insert into student values('1011001','manan','subhasnagar','bhavnagar',364001,'9429412345','m','23-dec-80',1,0);
SQL> insert into student values('1011002','mit','subhasnagar','bhavnagar',364001,'9949392929','m','12-feb-79',2,0);
SQL> insert into student values('1011003','mitva','gayatrinagar','bhavnagar',364001,'9327757560','f','12-jan-89',2,0);
SQL> insert into student values('1011005','bhavik','paldi','ahmedabad',400201,'079-26978212','m','31-jan-89',1,1);
SQL> insert into student values('1011006','disha','indiracircle','rajkot',456789,'9897867908','f','16-jan-88',3,0);
SQL> insert into student values('0910007','pratik','bapunagar','ahmedabad',475747,'8978675612','m','24-mar-87',2,0);
SQL> insert into student values('0901019','jaydip','uni. road','rajkot',432145,NULL,'m','12-dec-72',4,0);
SQL> insert into student values('0910060','rajesh','bapunagar','ahmedabad',344534,'5423678901','m','23-mar-81',3,1);

Table name: vendor
        --Dynamic insert
SQL> insert into vendor values(&ven_code,'&name','&addres','&city',&pincode,'&phoneno');

        --Static insert
SQL> insert into vendor values(1,'Shah and shah','Bapunagar','Ahmedbad',453423,079-8967456);
SQL> insert into vendor values(2,'Lok-shakti','Hill drive','Bhavnagar',453532,9809807091);
SQL> insert into vendor values(3,'Deep book stall','Race-cross','Rajkot',323434,8978674560);
SQL> insert into vendor values(4,'Rangoli book stall','Paldi','Ahmedabad',345678,7898456783);
SQL> insert into vendor values(5,'Atul book stall','Sardarnagar','Bhavnagar',364001,9898674523);

Table name: publisher
        --Dynamic insert
	SQL> insert into publisher values(&pub_code,'&name','&place');

            --Static insert
SQL> insert into publisher values(1,'Nirav Prakashan','Ahmedabad');
SQL> insert into publisher values(2,'Sharda Prakashan','Rajkot');
SQL> insert into publisher values(3,'India book publication','Baroda');
SQL> insert into publisher values(4,'Tata book publication','Baroda');
SQL> insert into publisher values(5,'Bharat book publication','Rajkot');
SQL> insert into publisher values(6,'Star book publication','Ahmedabad');
SQL> insert into publisher values(7,'College book publication','Ahmedabad');

Table name: book
        --Dynamic insert
SQL> insert into book values(&accno,'&title','&author',&pub_code,&ven_code,&price,&pages,&status,'&language');
        --Static insert
SQL> insert into book values(1,'Progrmming in C','M. R. Shah',1,1,200.00,180,1,'English');
SQL> insert into book values(2,'FoxPro 2.6','K.U. Jain',2,2,350.00,230,1,'English');
SQL> insert into book values(3,'Visual FoxPro','K.U. Jain',4,2,180.00,120,2,'English');
SQL> insert into book values(4,'DTP','R.N.Chavda',3,3,190.00,200,1,'Gujrati');
SQL> insert into book values(5,'Page Maker 7.0','R.N.Chavda',2,4,430.00,230,1,'English');
SQL> insert into book values(6,'Data warehousing','K.U. Jain',4,1,425.,345,2,'English');
SQL> insert into book values(7,'DBMS','K.U. Jain',5,2,350.00,245,1,'English');
SQL> insert into book values(8,'C++ programming','A.M. Sheth',6,2,430.00,344,1,'English');
SQL> insert into book values(9,'Networking','A.M. Sheth',3,5,250.00,220,1,'Gujrati');
SQL> insert into book values(10,'Networking','R.K. Shah',7,5,345.00,310,2,'Hindi');
SQL> insert into book values(11,'Java','V.H. Mehta',2,1,300.00,230,2,'English');
SQL> insert into book values(12,'J2ME','V.H. Mehta',4,1,543.00,323,1,'English');
SQL> insert into book values(13,'Mobil Technology','V.K. Rathod',3,3,650.00,450,1,'Hindi');
SQL> insert into book values(14,'Mobile Programming','V.K. Rathod',2,4,315.00,200,1,'English');
SQL> insert into book values(15,'VB.Net','M. R. Shah',1,5,230.00,190,2,'English');
SQL> insert into book values(16,'VB.NET','K.U. Jain',2,3,255.00,322,0,'English');
SQL> insert into book values(17,'C#.NET','A.M. Sheth',4,3,365.00,234,2,'English');
SQL> insert into book values(18,'Linux','R.N.Chavda',5,3,99.00,80,2,'Gujrati');
SQL> insert into book values(19,'Unix','R.N.Chavda',3,3,195.00,320,1,'English');
SQL> insert into book values(20,'DTP','R.K. Shah',3,2,210.00,342,1,'English');

Table name: book_transaction
        --Dynamic insert
SQL> insert into book_transaction values(&tranid,&accno,'&rollno','&iss_date','&ret_date');

        --Static insert
SQL> insert into book_transaction values(1,1,'0910001','12-dec-10','20-dec-10');
SQL> insert into book_transaction values(2,2,'0910002','15-dec-10','18-dec-10');
SQL> insert into book_transaction values(3,3,'1011001','15-dec-10','22-dec-10');
SQL> insert into book_transaction values(4,4,'1011002','16-dec-10','22-dec-10');
SQL> insert into book_transaction values(5,3,'1011003','23-dec-10','26-dec-10');
SQL> insert into book_transaction values(6,5,'1011005','23-dec-10','24-dec-10');
SQL> insert into book_transaction values(7,6,'1011006','23-dec-10','30-dec-10');
SQL> insert into book_transaction values(8,8,'0910007','23-dec-10','27-dec-10');
SQL> insert into book_transaction values(9,14,'0901019','23-dec-10','30-dec-10');
SQL> insert into book_transaction values(10,15,'0910060','23-dec-10','28-dec-10');
SQL> insert into book_transaction values(11,17,'0910001','23-dec-10','29-dec-10');
SQL> insert into book_transaction values(12,2,'0910002','23-dec-10','30-dec-10');
SQL> insert into book_transaction values(13,20,'1011001','12-JAN-11',NULL);
SQL> insert into book_transaction values(14,3,'1011002','18-JAN-11',NULL);
SQL> insert into book_transaction values(15,5,'1011003','22-JAN-11',NULL);
SQL> insert into book_transaction values(16,6,'1011005','25-JAN-11',NULL);
SQL> insert into book_transaction values(17,2,'1011006','12-FEB-11',NULL);
SQL> insert into book_transaction values(18,1,'0910007','20-FEB-11',NULL);
SQL> insert into book_transaction values(19,4,'0901019','22-FEB-11',NULL);
SQL> insert into book_transaction values(20,7,'0910060','23-FEB-11',NULL);
SQL> insert into book_transaction values(21,9,'0910002','22-MAR-11',NULL);
SQL> insert into book_transaction values(22,8,'1011002','25-MAR-11',NULL);
SQL> insert into book_transaction values(23,12,'1011003','27-MAR-11',NULL);
SQL> insert into book_transaction values(24,13,'0901019','27-MAR-11',NULL);
SQL> insert into book_transaction values(25,14,'0901019','12-APR-11',NULL);

1. List all students. 
Ans.
	SQL> select * from student;

2. List vendors living in Bhavnagar. 
Ans.
	SQL> select * from vendor where city='Bhavnagar';

3. List all publisher order by name. 
Ans.
	SQL> select * from publisher order by name;

4. Display rollno, name and city of all students. 
Ans.
	SQL> select rollno,name,city from student;

5. Display accno, title and author of book whose price is greater than 200 
Ans.
	SQL> select accno,title,author from book where price>200;

6. Display the information of books written by ‘K.U.Jain’. 
Ans.
 	SQL> select * from book where author='K.U. Jain';

7. Display the information of male students 
Ans.
    QL> select * from student where gender='m';

8. Display the name and age of all students. 
Ans.
    SQL> select name,(to_char(sysdate,'YYYY')-to_char(dob,'YYYY')) as age From student;

9. Display the information of students whose age is less than 25 years as on 26-jan-2011. 
Ans.
    SQL> select * from student where months_between(to_date('26-01-2011','DD-MM-YYYY'),dob)/12<25;

10. Display the information of students whose account are lock. 
Ans.
	SQL> select * from student where status=1;

11. Display name of students in upper case who are living in Rajkot city. 
Ans.
	SQL> select upper(name) as name from student;

12. Display Title and publisher of all books. 
Ans.
    SQL> select title,name from book b,publisher p where b.pub_code=p.pub_code;

13. List the information of all books in descending order of price. 
Ans.
    SQL> select * from book order by price desc;
14. Display the information of books written in “Gujrati” language. 
Ans.
    SQL> select * from book where language='Gujrati';

15. List the student living in Bhavnagar or Rajkot. 
Ans.
    SQL> select name from student where city='bhavnagar' or city='rajkot';

16. List the students whose birthday is in month of December. 
Ans.
    SQL> select name from student where dob like '%DEC%';

17. Display the title of books which are most demanded. 
Ans.
    SQL> select b.title from book b,book_transaction t,student s where s.rollno=t.rollno and t.accno=b.accno group by b.title having count(*)=(select max(Total_book_reders) from (select count(*) as Total_book_reders from book b2,book_transaction t2 where b2.accno=t2.accno group by b2.title));

18. Display name of students who has issued maximum books. 
Ans.
    SQL> select s.name from book b,book_transaction t,student s where s.rollno=t.rollno and t.accno=b.accno group by s.name having count(*)=(select max(Total_book_reders) from (select count(*) as Total_book_reders from book b2,book_transaction t2,student s2 where s2.rollno=t2.rollno and b2.accno=t2.accno group by s2.name));

19. Display the title of book which is never issued. 
Ans.
    SQL> select b.title from book b where accno not in(select accno from book_transaction);

20. Display number of books issued to “Jaydip” but not returned by him. 
Ans.
    SQL> select count(b.title)"Not Return by Jaydip" from student s,book b,book_transaction t where s.name='jaydip' and s.rollno=t.rollno and b.accno=t.accno and ret_date is null;

21. Display name of students who have been a books. 
Ans.
    SQL> select distinct s.name from student s,book b,book_transaction t where s.rollno=t.rollno and b.accno=t.accno;

22. How many books have been issued to students living in Rajkot. 
Ans.
    SQL> select s.name,count(b.title) as total_books from student s,book b,book_transaction t where s.city='rajkot' and b.accno=t.accno and s.rollno=t.rollno group by s.name;

23. List the books purchased from vendor ‘Shah & shah’ 
Ans.
    SQL> select v.name,count(b.title) as total_books from vendor v,book b where v.name='shah and shah' and v.ven_code=b.ven_code group by v.name;

24. Display the total number of books published by each publisher 
Ans.
    SQL> select p.name,count(b.title) as total_books from publisher p,book b where p.pub_code=b.pub_code group by p.name;

25. Find out which publisher has published maximum books. 
Ans.
    SQL> select p.name from publisher p,book b where p.pub_code=b.pub_code group by p.name having count(*)=(select max(book_count) from (select count(*) as book_count from publisher p2,book b2 where p2.pub_code=b2.pub_code group by p2.name));

26. Display name of all students by concocting Mr. with male students and Ms. With female students. 
Ans.
    SQL> select case when gender='m' then 'Mr.'||name when gender='f' then 'Ms.'||name end as name from student; 

27. Display the total number of book published from each city. 
Ans.
    SQL> select p.place,count(b.title) as total_books_published from publisher p,book b where p.pub_code=b.pub_code group by p.place;

28. Display the name of students who have read the book of publisher  ‘Nirav Prakashan’ 
Ans.
    SQL> select s.name from student s,publisher p,book b,book_transaction t where s.rollno=t.rollno and b.accno=t.accno and p.pub_code=b.pub_code and p.name='Nirav Prakashan';

29. Display book title, name of publisher and name of vendors of each book. 
Ans.
    SQL> select b.title as book_title,p.name as publisher_name,v.name as vendor_name from book b,publisher p,vendor v where b.pub_code=p.pub_code and b.ven_code=v.ven_code;

30. Display how many times each book has been issued. 
Ans.
    SQL> select b.title,count(b.title) as times_issued from book b,book_transaction t where b.accno=t.accno group by b.title;

31. Display books title containing ‘M’ as one of the character. 
Ans.
    SQL> select title from book where title like '%M%' or title like '%m%';

32. Display author name and total number of books written by each author. 
Ans.
    SQL> select author,count(title) as written_books from book group by author;

33. Display book title and total number of books of each title. 
Ans.
    SQL> select title,count(title) as numbers_of_book from book group by title;

34. Display name of student and total transaction performed by each of them. 
Ans.
    SQL> select s.name,count(t.rollno) as total_transaction from student s,book b,book_transaction t where s.rollno=t.rollno and b.accno=t.accno group by s.name;

35. Display the students whose birth-days are coming in current month. 
Ans.
    SQL> select name from student where to_char(dob,'MM')=to_char(sysdate,'MM');

36. Display the length of the shortest name in the student table. 
Ans.
    SQL> select min(length(name)) as length_of_shortest_name from student;

37. Display the average cost of book published by  “ India book publication” 
Ans.
    SQL> select avg(b.price) as average_cost from publisher p,book b where p.pub_code=b.pub_code and p.name='India book publication';

38. How many transactions are performed by female students? 
Ans.
    SQL> select count(t.rollno) as female_transaction from student s,book b,book_transaction t where s.rollno=t.rollno and b.accno=t.accno and s.gender='f';

39. Display the students who were born on the last day of the month. 
Ans.
    SQL> select name from student where dob=last_day(dob);

40. Display the title of the books whose name contain more than 1 word. 
Ans.
    SQL> select title from book where (length(trim(title))-length(replace(trim(title),' ','')))>=1;

41. Display number of male and female students living in each city.
Ans.
    SQL> select city,count(case when gender='m' then 1 end) as Male_student,count(case when gender='f' then 1 end) as female_student from student group by city;

42. Display the number of students born in each year. 
Ans.
    SQL> select to_char(dob,'YYYY'),count(name) as numbers_born_in_year from student group by to_char(dob,'YYYY');

43. Display the number of student born in each month. 
Ans.
    SQL> select to_char(dob,'MONTH'),count(name) as numbers_born_in_month from student group by to_char(dob,'MONTH');

44. Display the average price of books written by each author. 
Ans.
    SQL> select author,avg(price) as average_price from book group by author;

45. How many male students are above age of 20 
Ans.
    SQL> select count(name) as above_age_20_male_student from student where floor(months_between(sysdate,dob)/12)>20;

46. Which student has been issued the same book more than one times? 
Ans.
    SQL> select s.name from student s,book b,book_transaction t where s.rollno=t.rollno and t.accno=b.accno group by s.name,b.title having count(b.title)>1;

47. Which book is issued to same student more than one times? 
Ans.
    SQL> select b.title from student s,book b,book_transaction t where s.rollno=t.rollno and t.accno=b.accno group by s.name,b.title having count(b.title)>1;

48. Display the name of students who have  read the book Visual FoxPro  or FoxPro 2.6. 
Ans.
    SQL> select distinct s.name from student s,book b,book_transaction t where s.rollno=t.rollno and b.accno=t.accno and (b.title='Visual FoxPro' OR b.title='FoxPro 2.6');

49. Display the title of books written by two different authors. 
Ans.
    SQL> select title from book group by title having count(author)=2;

50.. Display the books of price between 200 to 400 
Ans.
    SQL> select price from book where price between 200 and 400;

51. Display the books  of more than 300 pages. 
Ans.
    SQL> select title from book where pages>300;

52. List the students who have read the books which contain more than 300 pages? 
Ans.
    SQL> select s.name from student s,book b,book_transaction t where s.rollno=t.rollno and b.accno=t.accno and b.pages>300;

53. Display name of students who have read the book ‘Data Warehousing’. 
Ans.
    SQL> select s.name from student s,book b,book_transaction t where s.rollno=t.rollno and b.accno=t.accno and b.title='Data warehousing';

54. Display the name of students who have read the book of author  ‘ R. N. Chavda’ 
Ans.
    SQL> select s.name from student s,book b,book_transaction t where s.rollno=t.rollno and b.accno=t.accno and b.author='R.N.Chavda';

55. Display the books which are returned within 7 days. 
Ans.
    SQL> select b.title from student s,book b,book_transaction t where s.rollno=t.rollno and b.accno=t.accno and ret_date is not null and (ret_date-iss_date)between 0 and 7;

57. Display the name of students who kept book more than 7 days. 
Ans.
    SQL> select b.title from student s,book b,book_transaction t where s.rollno=t.rollno and b.accno=t.accno and ret_date is not null and (ret_date-iss_date)not between 0 and 7;

58. Display name of  students which contain more than two occurrences of character ‘A’  
Ans.
    SQL> select name from student where length(upper(name))-length(replace(upper(name),'A',''))>2;

59. Display the length of book title which contain maximum characters in book title. 
Ans.
    	SQL> select max(length(title)) as maximum_length from book;

60. Display name of students who have read same book which is read by  ‘Dharmi’ 
Ans.
    SQL> select s.name from student s,book_transaction t where s.rollno=t.rollno and s.name!='dharmi' and t.accno in(select t.accno from book_transaction t,student s where t.rollno=s.rollno and s.name='dharmi');

61. Display name of students who have read the most expensive book.  
Ans.
    SQL> select s.name from student s,book b,book_transaction t where s.rollno=t.rollno and b.accno=t.accno and b.price=(select max(price) from book);

62. Display  the name of youngest student. 
Ans.
    SQL> select name from student where dob=(select min(dob) from student);

63. Display book title that has maximum readers. 
Ans.
    SQL> select b.title from book b,book_transaction t,student s where s.rollno=t.rollno and b.accno=t.accno group by b.title having count(*)=(select max(Total_book_reders) from (select count(*) as Total_book_reders from book b2,book_transaction t2 where b2.accno=t2.accno group by b2.title));

64. Display costliest title of each publication. 
Ans.
    SQL> select b.price,b.title,p.name from book b,publisher p where p.pub_code=b.pub_code;

65. List the books whose cost is below average price of books? 
Ans.
    SQL> select price from book where price<(select avg(price) from book);

66. Display the title of book  in each language which contain maximum pages 
Ans.
    SQL> select language,title,pages from book b where pages=(select max(pages) from book where language=b.language);

67. Which books are written in more than one language? 
Ans.
    SQL> select title from book group by title having count(language)>1;

68. Display the name and age of each student in descending order of age. 
Ans.
    SQL> select name,floor(months_between(sysdate,dob)/12) as age from student;

69. Display number of students living in each city. 
Ans.
    SQL> select city,count(name) as numbers_of_student from student group by city;

70. Display name of students and number of books read by each students. 
Ans.
    SQL> select s.name,count(b.title) as book_read from student s,book b,book_transaction t where s.rollno=t.rollno and b.accno=t.accno group by s.name;