CREATE TABLE publisher(pub_code NUMBER(3) PRIMARY KEY,
name VARCHAR2(30) NOT NULL,
place VARCHAR2(50)
);

insert into publisher values(&pub_code,'&name','&place');

insert into publisher values(1,'Nirav Prakashan','Ahmedabad');
insert into publisher values(2,'Sharda Prakashan','Rajkot');
insert into publisher values(3,'India book publication','Baroda');
insert into publisher values(4,'Tata book publication','Baroda');
insert into publisher values(5,'Bharat book publication','Rajkot');
insert into publisher values(6,'Star book publication','Ahmedabad');
insert into publisher values(7,'College book publication','Ahmedabad');