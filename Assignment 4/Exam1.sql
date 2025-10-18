create table exam1(rollno number(4) references student1(rollno),
paperno number(4) check(paperno between 101 and 103),
marks number(3) check(marks>0)
);

insert into exam1 values (&rollno,&paperno,&marks);

insert into exam1 values (1001, 101, 85);
insert into exam1 values (1001, 102, 78);
insert into exam1 values (1001, 103, 90);
insert into exam1 values (1003, 101, 88);
insert into exam1 values (1003, 102, 76);
insert into exam1 values (1003, 103, 82);
insert into exam1 values (1004, 101, 92);
insert into exam1 values (1004, 102, 89);
insert into exam1 values (1004, 103, 94);
insert into exam1 values (1002, 101, 75);
insert into exam1 values (1002, 103, 80);
insert into exam1 values (1006, 102, 85);
insert into exam1 values (1006, 103, 87);
insert into exam1 values (1005, 101, 65);
insert into exam1 values (1007, 102, 70);
