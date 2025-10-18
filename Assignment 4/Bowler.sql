create table bowler(name varchar2(20) not null,
sname varchar2(20) not null,
country varchar2(30) check(country in('INDIA','Australia','New Zealand')),
wickets number(5) check(wickets>0)
);

insert into bowler values ('&name','&sname','&country',&wickets);

insert into bowler values ('Jasprit', 'Bumrah', 'INDIA', 320);
insert into bowler values ('Pat', 'Cummins', 'Australia', 280);
insert into bowler values ('Trent', 'Boult', 'New Zealand', 295);
insert into bowler values ('Mohammed', 'Shami', 'INDIA', 250);
insert into bowler values ('Josh', 'Hazlewood', 'Australia', 265);