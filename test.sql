create database newone;

create table test_table(
testid int not null unique,
testname VARCHAR(50) unique
, testdate date not null,
primary key(testid));


insert into test_table (testid,testname,testdate) values
(1,'maha','2001-10-11'),
(2,'wardah','2001-10-11'),
(3,'abeer','2001-10-11'),
(4,'talha','2001-10-11'),
(5,'suha','2001-10-11');

delete from test_table WHERE testid=2;

drop table test_table;

drop database newone;

alter table test_table add age int CHECK(age between 13 and 120);

alter table test_table drop age