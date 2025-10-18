create table batsman(name varchar2(20) not null,
surname varchar2(20) not null,
country varchar2(30) check(country in('INDIA','Australia','New Zealand')),
runs number(5) check(runs>0)
);

insert into batsman values ('&name','&surname','&country',&runs);

insert into batsman values ('Virat', 'Kohli', 'INDIA', 12500);
insert into batsman values ('Steve', 'Smith', 'Australia', 9500);
insert into batsman values ('Kane', 'Williamson', 'New Zealand', 9200);
insert into batsman values ('Rohit', 'Sharma', 'INDIA', 10000);
insert into batsman values ('David', 'Warner', 'Australia', 8900);