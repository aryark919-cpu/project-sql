
create database bookstore;
use bookstore;
create table books(book_id int primary key ,title varchar(100), author varchar(50),price decimal(10,1) check(price>0),genre varchar(20) default'self-help');
select*from books


insert into books(book_id,title, author,genre,price)
values
(1,'The Lord of the Rings ','J.R.R Tolkein','Fantasy',29),
(2,'Pride and Prejudice','Jane Austen','Romance',15.99),
(3,'To Kill a Mockingbird','Harper Lee','Fiction',12.9),
(4,'The Hitchhikers Guide to the Galaxy','Douglas Adams','Science Fiction',19.99),
(5,'The Silent Patient','Alex Michaelides','Thriller',14.99);

update books set price=10.9 where book_id=1;
update books set price=29 where book_id=3;
update books set price=15 where book_id=4;
update books set price=20 where book_id=5;

DROP TABLE books;
create table customers(customer_id int primary key, name varchar(50),city varchar(50), phone_number varchar(20) unique);
select*from customers

insert into customers(customer_id,name,city,phone_number) values (101,'Alice Johnson','New York','123-456-7890'),(102,'Bob',' Los Angeles','987-654-3210'),
(103 ,'Charlie Brown','Chicago','555-555-5555'),(104,'David Lee','Houston','444-444-4444'),(105,'Emily Wilson','Miami','333-333-3333');

drop table customers

select title from books;
select title from books where price>15;
select title,author from books where genre='Fantasy';
select title from books where price<20;
select title,author from books where book_id in (1,2,3)



alter table books add publisher varchar(20);
alter table books alter column price decimal(10,2);
exec sp_rename 'books.genre','category', 'column';
update books set price=17.99 where book_id=2;
update books set publisher='Penguin Random House' where category='Science fiction';



delete from books where book_id=4;
alter table books drop column publisher;
truncate table customers;
drop table customers;
drop database bookstore;

--SQL query 2

select*from books
select*from customers;

update books set price=17 where book_id=2;
select name,phone_number from customers where customer_id in (102,104)

exec sp_rename 'books.category','genre','column';

--To store a query
create procedure CSP2
as
select name,phone_number from customers where customer_id in (102,104);
exec CSP2;


EXEC CSP2;

create procedure sp_ab3 
@author varchar(50), @category varchar(50)
as
select*from books where
author=@author and genre=@category

exec sp_ab3 @author= 'Harper Lee', @category ='Fiction';
EXEC sp_ab3 'Harper Lee', 'Fiction';
---------------------------------------------------------
-- constraints
-- rules enforced upon columns

--primary key
-- can never be null
--should be unique

create table primary_tb(id int primary key, name varchar(20))
select*from primary_tb
insert into primary_tb (id,name) values (1,'Alan'),(2,'Zara');
insert into primary_tb values (1,'arya')


--default
--assigns a predefined value to a column if no values are given
create table default_tb(id int primary key, name varchar(20) default 'Guest')

insert into default_tb values (1,'Alan')
select*from default_tb
insert into default_tb (id) values (2),(3)
select*from default_tb;

--unique
--guarantees that all values in a column are unique


create table unique_tb(id int primary key, email varchar(30) unique)
insert into unique_tb values (1,'aryark919@gmail.com'),(2,'rkkeekanam@gmail.com');
select*from unique_tb
insert into unique_tb values (3,'aryark919@gmail.com'),(4,'rkkeekanam@gmail.com');
drop table unique_tb


--null, not null
create table null_tb(id int,name varchar(20) null, city varchar(20) not null)
select*from null_tb
insert into null_tb(id,city) values(1,'Calicut'),(2,'Thrissur')
insert into null_tb(id,name) values(3,'Arya');

--check

create table check_tb(id int primary key, age int check(age>18))
insert into check_tb values(1,19)
insert into check_tb values(2,18)
select*from check_tb

--foreign key
--establishing relationship btw tables
--enforces referential integrity

create table orders(order_id int primary key ,orderdate date, b_id int foreign key references books(book_id),cust_id int foreign key references customers(customer_id));

select*from orders

drop table orders;

select*from books
select*from customers
select*from orders

drop table books
create table books(book_id int primary key,title varchar(100), author varchar(50),price decimal(10,1),genre varchar(20));
select*from books


insert into books(book_id,title, author,genre,price) values(1,'The Lord of the Rings ','J.R.R Tolkein','Fantasy','29'),(2, 'Pride and Prejudice','Jane Austen','Romance','15.99'),
(3,'To Kill a Mockingbird','Harper Lee','Fiction',12.9),(4, 'The Hitchhikers Guide to the Galaxy','Douglas Adams','Science Fiction',19.99),(5, 'The Silent Patient','Alex Michaelides','Thriller',14.99);

create table orders(order_id int primary key ,orderdate date, b_id int foreign key references books(book_id),cust_id int foreign key references customers(customer_id));
select*from orders

insert into orders values (100,'2023-05-21',3,102);
insert into orders values (111,'2024-12-04',2,104),(112,'2024-04-04',2,105)

drop table orders 
drop table books 
drop table customers

create table orders1(order_id int primary key ,customer_id int foreign key references customers(customer_id), book_id int foreign key references books(book_id),quantity int);
select*from orders1
insert into orders1(order_id,customer_id,book_id,quantity) values(1,101,5,3),(2,103,4,3),
(3,105,2,5);


--types of data integrity
--entity integrity
--doamin integrity
--referential integrity
--user defined integrity
/*how do you ensure data integrity in sql
normalisation*/

create table abc(id int, name varchar(20),email varchar(30));
select*from abc
alter table abc alter column email varchar(30) not null;
alter table abc alter column id int not null;
alter table abc add primary key (id);

create table efg(id int, name varchar(20),email varchar(30));
select*from efg
alter table efg alter column id int not null;
alter table efg add constraint pk_123 primary key(id);
alter table efg add constraint uq_356 unique(name);

