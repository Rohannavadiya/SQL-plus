create table employee(emp_id number(3) primary key,
emp_name varchar2(20) not null,
doj date,
dob date,
salary number(7) not null,
dept_id number(3) references department(dept_id)
);

INSERT INTO employee VALUES (&emp_id,'&emp_name','&DOJ','&DOB',&salary,&dept_id);

INSERT INTO employee VALUES (201, 'Amit Kumar', TO_DATE('15-JAN-2020','DD-MON-YYYY'), TO_DATE('05-MAY-1995','DD-MON-YYYY'), 45000, 101);
INSERT INTO employee VALUES (202, 'Ravi Sharma', TO_DATE('10-MAR-2018','DD-MON-YYYY'), TO_DATE('20-JUL-1992','DD-MON-YYYY'), 55000, 102);
INSERT INTO employee VALUES (203, 'Priya Singh', TO_DATE('25-APR-2019','DD-MON-YYYY'), TO_DATE('12-DEC-1993','DD-MON-YYYY'), 60000, 103);
INSERT INTO employee VALUES (204, 'Neha Gupta', TO_DATE('01-JUN-2021','DD-MON-YYYY'), TO_DATE('15-MAR-1997','DD-MON-YYYY'), 40000, 104);
INSERT INTO employee VALUES (205, 'Suresh Yadav', TO_DATE('17-AUG-2017','DD-MON-YYYY'), TO_DATE('22-AUG-1990','DD-MON-YYYY'), 65000, 102);
INSERT INTO employee VALUES (206, 'Pooja Verma', TO_DATE('09-OCT-2016','DD-MON-YYYY'), TO_DATE('30-SEP-1991','DD-MON-YYYY'), 70000, 105);
INSERT INTO employee VALUES (207, 'Arjun Patel', TO_DATE('12-NOV-2020','DD-MON-YYYY'), TO_DATE('10-JAN-1996','DD-MON-YYYY'), 47000, 101);
INSERT INTO employee VALUES (208, 'Sneha Joshi', TO_DATE('03-DEC-2015','DD-MON-YYYY'), TO_DATE('25-MAY-1989','DD-MON-YYYY'), 75000, 104);
INSERT INTO employee VALUES (209, 'Vikas Mehra', TO_DATE('18-FEB-2022','DD-MON-YYYY'), TO_DATE('18-APR-1998','DD-MON-YYYY'), 42000, 103);
INSERT INTO employee VALUES (210, 'Kiran Rao', TO_DATE('27-MAY-2019','DD-MON-YYYY'), TO_DATE('14-FEB-1994','DD-MON-YYYY'), 58000, 105);
