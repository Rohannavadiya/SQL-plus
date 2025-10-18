1. Display the  details of all transaction perform by account holder.                                 
Ans.
	SQL> select * from transaction;

2. Display all details of branch. 
Ans.
	SQL> select * from branch;

3. Display account number of account holder and their branchname. 
Ans.
    SQL> select distinct a.acc_no,b.branch_name from acc_master a,transaction t,branch b where a.acc_no=t.acc_no and b.branch_no=t.branch_no;

4. Display total number of transaction. 
Ans.
    SQL> select count(acc_no)"Total Number of Transaction" from transaction;

5. Display highest transaction amount. 
Ans.
	SQL> select max(acc_tran_amount)"Highest Transaction Amount" from transaction;

6. Display lowest transaction amount. 
Ans.
    SQL> select min(acc_tran_amount)"Lowest Transaction Amount" from transaction;

7. Display branch name of bank where branch name and branch address are same. 
Ans.
	SQL> select branch_name from branch where branch_name=branch_add;

8. Display account number whose total transaction amount exceeded 15000. 
Ans.
	SQL> select a.acc_no from acc_master a,transaction t where a.acc_no=t.acc_no group by a.acc_no having sum(t.acc_tran_amount)>15000;

9. Display total transaction amount for each account holder. 
Ans.
    SQL> select acc_no,sum(acc_tran_amount)"Total Transaction Amount" from transaction group by acc_no;

10. Display total number of transaction for each account holder. 
Ans.
SQL> select acc_no,count(acc_no)"Total Transaction" from transaction group by acc_no;

11. Display total number of  branch in each city . 
Ans.
    SQL> select branch_city,count(branch_city)"Total Number of Branch" from branch group by branch_city;

12. Display details of account holder who have performed transaction during current month. 
Ans.
    SQL> select * from acc_master where acc_no=(select acc_no from transaction where to_char(acc_tran_date,'MMYYYY')=to_char(sysdate,'MMYYYY'));

13. Display details of account holders who have performed transaction during current week. 
Ans.
    SQL> select * from acc_master where acc_no=(select acc_no from transaction where to_char(acc_tran_date,'WMMYYYY')=to_char(sysdate,'WMMYYYY'));

14. Display details of account holder who have performed more than two transaction during current month. 
Ans.
    SQL> select * from acc_master where acc_no in (select t.acc_no from transaction t,acc_master a where a.acc_no=t.acc_no and to_char(t.acc_tran_date,'MMYYYY')=to_char(sysdate,'MMYYYY')  group by t.acc_no HAVING count(t.acc_tran_amount)>2);

15. Display transaction date in following format 24th-january-2011. 
Ans.
	SQL> select to_char(acc_tran_date,'DDTH-MONTH-YYYY') from transaction;

16. Display details of account holders who have performed transactions during the end of month. 
Ans.
    SQL> select * from acc_master where acc_no=(select t.acc_no from transaction t,acc_master a where a.acc_no=t.acc_no and acc_tran_date=last_day(acc_tran_date));

17. Display details of account holders who have performed transactions during first quarter of the year. 
Ans.
    SQL> select * from acc_master where acc_no in (select distinct t.acc_no from transaction t,acc_master a where a.acc_no=t.acc_no and to_char(t.acc_tran_date,'MON') in ('JAN','FEB','MAR') and to_char(t.acc_tran_date,’YYYY’)=to(sysdate,’YYYY’));

18. Display maximum transaction amount of each account holder. 
Ans.
    SQL> select acc_no,max(acc_tran_amount)"Maximum Transaction" from transaction group by acc_no;

19. Display total  number of account in each branch. 
Ans.
    SQL> select b.branch_name,count(a.acc_no) as Total_account from acc_master a,transaction t,branch b where t.acc_no=a.acc_no and t.branch_no=b.branch_no group by b.branch_name;

20. Display account number of account holder who has highest transaction amount. 
Ans.
    SQL> select a.acc_name from acc_master a,transaction t where a.acc_no=t.acc_no and t.acc_tran_amount=(select max(acc_tran_amount) from transaction);

21. Display account number of account holder who has lowest transaction amount. 
Ans.
    SQL> select a.acc_name from acc_master a,transaction t where a.acc_no=t.acc_no and t.acc_tran_amount=(select min(acc_tran_amount) from transaction);

22. Display branch number who have more than 5 account holders 
Ans.
    SQL> select b.branch_name from branch b,transaction t, acc_master a where a.acc_no=t.acc_no and t.branch_no=b.branch_no group by b.branch_name having count(t.acc_no)>5;

23. Display details of branch available in ahmedabad city. 
Ans.
	SQL> select * from branch where branch_city='Ahmedabad';

24. Display names of account holder who have perform atleast two transactions. 
Ans.
    SQL> select a.acc_name from acc_master a,transaction t,branch b where a.acc_no=t.acc_no and t.branch_no=b.branch_no group by a.acc_name having count(t.acc_tran_amount)>=2;

25. Display name of account holders who have not perform any transaction. 
Ans.
    SQL> select acc_name from acc_master where acc_no not in (select distinct acc_no from transaction);

26. Display name of bank in which account holder has highest transaction amount. 
Ans.
    SQL> select b.branch_name from acc_master a,transaction t,branch b where a.acc_no=t.acc_no and t.branch_no=b.branch_no and t.acc_tran_amount=(select max(acc_tran_amount) from transaction);

27. Display name of account holder whose branch city is bhavnagar. 
Ans.
    SQL> select distinct a.acc_name from acc_master a,transaction t,branch b where a.acc_no=t.acc_no and t.branch_no=b.branch_no and b.branch_city='Bhavnagar';

28. Display name of branch who have no account holder. 
Ans.
    SQL> select distinct b.branch_name from transaction t,branch b where b.branch_no not in (select distinct branch_no from transaction);

29. Display name of cities in which two branches of bank are available. 
Ans.
    SQL> select branch_city from branch group by branch_city having count(branch_name)=2;

30. Display Account holder Name, Transaction date and branch name. 
Ans.
    SQL> select a.acc_name,t.acc_tran_date,b.branch_name from acc_master a,branch b,transaction t where a.acc_no=t.acc_no and b.branch_no=t.branch_no;

31. Display Transaction details performed in Mumbai. 
Ans.
    SQL> select * from transaction where branch_no=(select branch_no from branch where branch_city='Mumbai');

32. Display account holder name, transaction date for transaction performed in paldi branch. 
Ans.
    SQL> select a.acc_name,t.acc_tran_date from acc_master a,transaction t where a.acc_no=t.acc_no and t.branch_no=(select branch_no from branch where branch_name='Paldi');	

33. Display total transaction performed by sonali. 
Ans.
    SQL> select sum(t.acc_tran_amount) as Total_transaction_of_sonali from transaction t where t.acc_no=(select acc_no from acc_master where acc_name='Sonali' and acc_no=t.acc_no);

34. Drop column balance from account table. 
Ans.
	SQL> alter table acc_master drop column acc_balance;

35. Display Names of all account holder and balance of all account holder. 
Ans.
	SQL> select acc_name,acc_balance from acc_master;

36. Display Branch name and Total Transaction Amount for all branches of Ahmedabad.  
Ans.
    SQL> select b.branch_name,sum(t.acc_tran_amount) as Total_transaction_amount from transaction t,branch b,acc_master a where a.acc_no=t.acc_no and t.branch_no=b.branch_no and b.branch_city='Ahmedabad' group by b.branch_name;

37. Display name of account holder who has performed only withdrawal transaction. 
Ans.
    SQL> select distinct a.acc_name from acc_master a,transaction t where a.acc_no=t.acc_no and t.acc_tran_amount<0;

38. Display name of account holder who has performed only deposited transaction. 
Ans.
    SQL> select distinct a.acc_name from acc_master a,transaction t where a.acc_no=t.acc_no and t.acc_tran_amount>0;

39. Display name of account holder who has performed both type of transaction. 
Ans.
    SQL> select a.acc_name from acc_master a,transaction t where a.acc_no=t.acc_no and t.acc_tran_amount<0 group by a.acc_name having (select sum(acc_tran_amount) from transaction where acc_tran_amount>0)>0 and (select sum(acc_tran_amount) from transaction where acc_tran_amount<0)<0;

40. Display name of account holder who has not performed any transaction. 
Ans.
    SQL> select acc_name from acc_master where acc_no not in (select acc_no from transaction);

41. Display the transaction details for paldi branch 
Ans.
    SQL> select * from transaction where branch_no=(select branch_no from branch where branch_name='Paldi');

42. Display the transaction details for year 2005 
Ans.
	SQL> select * from transaction where to_char(acc_tran_date,'YYYY')=2005;

43. Display name of account holder and name of branch in which he/she has preformed transaction  order by name and branch name. 
Ans.
    SQL> select a.acc_name,b.branch_name from acc_master a,transaction t,branch b where a.acc_no=t.acc_no and b.branch_no=t.branch_no order by a.acc_name,b.branch_name;

44. Display last three character of branch names. 
Ans.
    SQL> select substr(trim(branch_name),-3) as Last_three_characters_of_branch from branch;

45. List the branch of ahmedabad city 
Ans.
	SQL> select branch_name from branch where branch_city='Ahmedabad';

46. List the name of account holder who has performed transaction in ahmedabad city 
Ans.
    SQL> select acc_name from acc_master where acc_no in (select distinct t.acc_no from transaction t,acc_master a,branch b where a.acc_no=t.acc_no and b.branch_no=t.branch_no and b.branch_city='Ahmedabad');

47. List account holder name  and transaction date in dd-month-yyyy format. 
Ans.
    SQL> select a.acc_name,to_char(acc_tran_date,'DD-MONTH-YYYY') as Account_transaction_date from acc_master a,transaction t where a.acc_no=t.acc_no;

48. List the transactions performed in January. 
Ans.
	SQL> select * from transaction where to_char(acc_tran_date,'MON')='JAN';

49. Deduct the 5%  income tax from transaction amount for transaction >=50000 as per government rules. 
Ans.
    SQL> update transaction set acc_tran_amount=acc_tran_amount-(acc_tran_amount*0.05) where acc_tran_amount>=50000;

50. Display the top 3 account holders with maximum balance.
Ans.
	SQL> select * from acc_master order by acc_balance desc fetch first 3 row only;