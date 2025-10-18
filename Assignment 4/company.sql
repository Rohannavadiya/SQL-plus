create table company(compno varchar2(4) primary key,
cname varchar2(20) not null,
city varchar2(30)
);

insert into company values ('&compno','&cname','&city');

insert into company values ('C001','Gopal Sales','BOMBAY');
insert into company values ('C002','Bharat Electronics','PUNE');
insert into company values ('C003','ABC India Pvt.Ltd','NAGPUR');