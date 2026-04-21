
create database bookstore_new;
use bookstore_new;
create table books(book_id int primary key ,title varchar(100), author varchar(50),price decimal(10,1) check(price>0),genre varchar(20) default'self-help');
select*from books

drop table books
insert into books(book_id,title, author,genre,price) values(1,'The Lord of the Rings ','J.R.R Tolkein','Fantasy','29'),(2, 'Pride and Prejudice','Jane Austen','Romance','15.99'),
(3,'To Kill a Mockingbird','Harper Lee','Fiction',12.9),(4, 'The Hitchhikers Guide to the Galaxy','Douglas Adams','Science Fiction',19.99),(5, 'The Silent Patient','Alex Michaelides','Thriller',14.99);

update books set price=10.9 where book_id=1;
update books set price=29 where book_id=3;
update books set price=15 where book_id=4;
update books set price=20 where book_id=5;

create table customers(customer_id int primary key, name varchar(50),city varchar(50), phone_number varchar(20) unique);
select*from customers

insert into customers(customer_id,name,city,phone_number) values (101,'Alice Johnson','New York','123-456-7890'),(102,'Bob',' Los Angeles','987-654-3210'),
(103 ,'Charlie Brown','Chicago','555-555-5555'),(104,'David Lee','Houston','444-444-4444'),(105,'Emily Wilson','Miami','333-333-3333');


create table orders(order_id int primary key ,orderdate date, b_id int foreign key references books(book_id),cust_id int foreign key references customers(customer_id));
select*from books


insert into orders values (100,'2023-05-21',3,102);
insert into orders values (111,'2024-12-04',2,104),(112,'2024-04-04',2,105)

select*from books
select*from customers
select*from orders

--inner join
--left join
--right join
--full join

--inner join
--shows only matching data
--(list of customers who ordered books)
select C.name, B.title from Customers as C
inner join orders as O on O.cust_id=C.customer_id
inner join BOOKS as B on O.b_id=B.book_id;

select C.name,B.title from customers as C
left join orders as O on O.cust_id=C.customer_id
left join books as B on O.b_id=B.book_id;

select B.author,B.title from books as B
inner join orders as O on O.b_id=B.book_id

--left join
--shows all data from left table +only matching data from right table 
select*from customers as C
left join orders as O on O.cust_id=C.customer_id;

--(show all books and customers who ordered them)
select B.title,C.name from books as B
left join orders as O on O.b_id=B.book_id
left join customers as C on C.customer_id=O.cust_id

--right join
--shows all data from right table+only matching data from left

select*from customers as C
right join orders as O on O.cust_id=C.customer_id;

--show all customers and only books they ordered
select B.title,C.name
from books as B
right join orders as O 
on O.b_id=B.book_id
right join customers as C
on C.customer_id=O.cust_id;

select B.title,C.name from customers as C
left join orders as O on O.cust_id=C.customer_id
left join books as B on O.b_id=B.book_id;
--full join
select*from orders as O
full join customers as C on C.customer_id=O.cust_id

--all books, all customers and all order dates 
select B.title,C.name,O.orderdate from books as B
full join orders as O on O.b_id=B.book_id
full join customers as C on C.customer_id=O.cust_id;


-- create new tables

create table students(student_id int primary key, student_name varchar(50),department varchar(50))
select*from students

insert into students(student_id,student_name,department) values (1,'Rahul','Computer Science'),(2,'Anjali','Electronics'),(3,'Vikram','Mechanical'),(4,'Sneha','Computer Science'),(5,'Arjun','Civil')

create table courses(course_id int primary key,course_name varchar(50),credits int);
insert into courses(course_id,course_name,credits) values (101,'Database Systems',4),(102,'Operasting Systems',3),(103,'Digital Electronics',3),(104,'Thermodynamics',4),(105,'Data Structures',4)
select*from courses
 
create table enrollment(enroll_id int primary key, student_id1 int foreign key references students(student_id) ,course_id1 int foreign key references courses(course_id), grade varchar(10))
insert into enrollment(enroll_id, student_id1,course_id1, grade) values (1,1,101,'A'),(2,1,105,'B'),(3,2,103,'A'),(4,4,101,'B'),(5,3,104,'C')
select*from enrollment

DROP TABLE enrollment;

select*from students
select*from courses
select*from enrollment

--display student names and the courses they enrolled in
select S.student_name,C.course_name from students as S
inner join enrollment as E on E.student_id1=S.student_id
inner join courses as C on E.course_id1=C.course_id;

--display student name and grade
select S.student_name,E.grade from students as S
inner join enrollment as E on E.student_id1=S.student_id

--display course names and grades of students 
select C.course_name,E.grade from enrollment as E
inner join courses as C on E.course_id1=C.course_id;

--display students who enrolled in any course
select S.student_name from students as S
inner join enrollment as E on E.student_id1=S.student_id;


--display course taken by student rahul
select C.course_name  from students as S
inner join enrollment as E on E.student_id1=S.student_id
inner join courses as C on E.course_id1=C.course_id
where S.student_name='Rahul';

--display all students and their courses(even if they are not enrolled)
select S.student_name,C.course_name from students as S
left join enrollment as E on E.student_id1=S.student_id
left join courses as C on E.course_id1=C.course_id;

--display all students and their grades
select S.student_name,E.grade from students as S
left join enrollment as E on E.student_id1=S.student_id
left join courses as C on E.course_id1=C.course_id;


--display students who are not enrolled in any course
select S.student_name from students as S
left join enrollment as E on E.student_id1=S.student_id
where E.student_id1 is null

--display all courses and students enrolled in them
select C.course_name,S.student_name from courses as C
left join enrollment as E on E.course_id1=C.course_id
left join students as S on E.student_id1=S.student_id

--display all students and courses whether enrolled or not
SELECT S.student_name, C.course_name 
FROM students AS S
FULL JOIN enrollment AS E
ON S.student_id = E.student_id1
FULL JOIN courses AS C
ON E.course_id1 = C.course_id;


--display all records from students and enrollments
SELECT *FROM students AS S
INNER JOIN enrollment AS E ON S.student_id = E.student_id1;
------------------------------------------------------------------------------------------------------------------------
--cross join
--returns cartesian product

select C.name as customers ,b.title as books 
from customers C
cross join  books B;

--self join
--used to join a table to itself

select*from customers

select a.name as customer1,b.name as customer2,a.city
from customers a
join customers b on a.city=b.city;

select a.title as books,a.genre,a.author
from books a 
join books b on a.genre=b.genre and a.author<>b.author

--identity(start,increment)
--auto increment

create table identity_tb(id int primary key identity(111,1),name varchar(50));
insert into identity_tb values('akhil'),('manu'),('ken')
select*from identity_tb
insert into identity_tb values('neethu'),('rahana')

create table age(name varchar(20),age int identity(5,5))
select*from age
insert into age values('akhil'),('manu'),('ken')

--sorting 
--order by
select*from books
select*from books order by price desc;
select*from books order by price asc;

--top
select top 3*from books;

 
select top 2 title,price from books order by price desc;

--functions
--aggregate functions(sum,min,max,avg)
select*from books
select sum(price) as total_price from books;
select min(price) as minimum_price from books;
select max(price) as maximum_price from books;
select avg(price) as average_price from books;

--
/*
Q1. Create a table Students with:
- student_id auto increment starting from 1
- student_name
- marks

Q2. Insert 5 students without inserting student_id.
Q3. Display all students sorted by marks in ascending order.
Q4. Display all students sorted by marks in descending order.
Q5. Display students sorted by student_name alphabetically.
Q6. Display students sorted by name in descending order.
Q7. Display the top 3 students.
Q8. Display top 2 students with highest marks.
Q9. Display top 1 student with lowest marks.
Q10. Find the total marks of all students.
Q11. Find the maximum marks.
Q12. Find the minimum marks.
Q13. Find the average marks.
Q14. Display top 2 highest marks using ORDER BY.
Q15. Display average marks of students.
Q16. Display student with highest marks.
Q17. Display student with lowest marks.
Q18. Display total number of students.
*/

create table students1(student_id int primary key identity(1,1),student_name varchar(30),marks int);
insert into students1 values ('Arya',100),('Binil',80),('Charu',70),('Diya',90),('Esha',60)
select*from students1

select*from students1 order by marks desc;
select*from students1 order by marks asc;

select*from students1 order by student_name asc;
select*from students1 order by student_name desc;
select top 3*from students1;

select top 2 student_name from students1 order by marks desc;
select top 1 student_name from students1 order by marks asc;

select sum(marks) as total_marks from students1;
select min(marks) as minimum_marks from students1;
select max(marks) as maximum_marks from students1;
select avg(marks) as average_marks from students1;

select top 2 marks from students1 order by marks desc;

select top 1 student_name from students1 order by marks desc;
select count(*) as total_students from students;

select*from books where price=(select min(price) as minimum_price from books);

--count
select count(author) as abc from books;

--distinct
select distinct genre from books;

select count(distinct genre) as distinct_genre from books;

--operators
create table operators_tb(value1 int,value2 int);
insert into operators_tb values(1,2),(4,5),(3,9),(5,8),(2,6);
select*from operators_tb;

--arithmetic operators
select*,value1+value2 as sum_col from operators_tb;
select*,value1-value2 as diff_col from operators_tb;
select*,value1*1.0/value2 as div_col from operators_tb;
select*,value1*value2 as product_col from operators_tb;
select*,value1%value2 as modulus_col from operators_tb;

select*,
value1+value2 as sum_col
,value1-value2 as diff_col 
,value1*1.0/value2 as div_col 
,value1*value2 as product_col 
,value1%value2 as modulus_col from operators_tb;

--logical operators(and,or,not)
select*from operators_tb where value1=5 and value2=8;
select*from operators_tb where value1=2 or value2=8;
select*from operators_tb where not value1=4 and not value2=5;
select*from operators_tb where not (value1=4 and value2=5);

--comparison operators
select*from operators_tb where value1=value2;
select*from operators_tb where value1!=value2;
select*from operators_tb where value1<>value2;
select*from operators_tb where value1<value2;
select*from operators_tb where value1>value2;
select*from operators_tb where value1<=value2;
select*from operators_tb where value1>=value2;

--special operators
select*from operators_tb where value1 between 0 and 4;
select*from operators_tb where value1 is null;
select*from operators_tb where value1 is not null;

insert into operators_tb (value2) values (9),(10);
drop table operators_tb;
select*from operators_tb;

select*from operators_tb where value1 in (4,3,1);

--wildcard matching
create table wild(id int primary key identity(1,1),name varchar(50));
insert into wild values ('John Doe'),('Jane Smith'),('Robert Johnson'),('Mary Brown'),('David Clark'),('Anna White')
select*from wild

select*from wild where name like 'J%';
select*from wild where name like 'M%';
select*from wild where name like '%H';
select*from wild where name like '_O%';
select*from wild where name like '__B%';
select*from wild where name like '%W_';
select*from wild where name like 'J%' or name like'%K'
select*from wild where name like '%hn%';
select*from wild where name like '%i_e%';

/*find all books thar are either fiction or science fiction 
and have a price less than 15$ */

--find all books that are not in the romance genre
--find all books which fall in the price range of 20 - 25 dollars
 /*find all customers who have made purchases in 'New York' or 
 'Los Angeles' and spent more than $10. */
select*from books
select*from books where (genre='Fiction' or genre='Science Fiction') and price<15;
select*from books where genre!='Romance';
select*from books where price between 20 and 25;
select*from customers
select*from orders


select C.name,C.city,B.price from customers as C
inner join orders as O on C.customer_id=O.cust_id
inner join books as B on B.book_id=O.b_id
where (C.city='Los Angeles' or C.city='New York' ) and B.price>10;

SELECT c.customer_id, c.name, c.city, b.title, b.price
FROM Customers c
inner JOIN Orders o 
    ON c.customer_id = o.cust_id
inner JOIN Books b 
    ON o.b_id = b.book_id
WHERE c.city IN ('New York', 'Los Angeles')
AND b.price > 10;

SELECT c.customer_id, c.name, c.city, b.title, b.price
FROM Customers c
inner JOIN Orders o 
    ON c.customer_id = o.cust_id
inner JOIN Books b 
    ON o.b_id = b.book_id
WHERE c.city IN ('New York', 'Los Angeles')
AND b.price > 10;

select * from customers
select * from orders
select * from books
----------------------------------------------------------
--set operators

create table emp1(id int primary key,name varchar(20),city varchar(40))
create table emp2(id int primary key,name varchar(20),city varchar(40))
insert into emp1 values(1,'Alice','Chennai'),(2,'Chad','Calicut'),(3,'Alan','New York')
insert into emp2 values(1,'Aswin','Calicut'),(2,'Bob','Kolkata'),(3,'Alan','New York')
select*from emp1
select*from emp2

--union
--combines all tables but removes duplicates
select*from emp1
union
select*from emp2
--union all
--combines all
select*from emp1
union all
select*from emp2
--intersect
--retrieves common data
select*from emp1
intersect
select*from emp2
--except
select*from emp1
except
select*from emp2

select*from emp2
except
select*from emp1
-----------------------------
create table OrdersTB(order_id int primary key,customer_id int,Product_Category varchar(30),Product_Subcategory varchar(30),Quantity int,Price int);
select*from OrdersTB
INSERT INTO OrdersTB(order_id, customer_id, Product_Category,Product_Subcategory, Quantity, Price) VALUES
(1001,101,'OFFICE SUPPLIES','PEN',1,200),
(1002,101,'OFFICE SUPPLIES','PENCIL',2,400),
(1003,102,'ELECTRONICS','PHONE',3,2500),
(1004,101,'ELECTRONICS','LAPTOP',1,3000),
(1005,101,'FURNITURE','TABLE',2,400),
(1006,102,'OFFICE SUPPLIES','PEN',3,250),
(1007,104,'OFFICE SUPPLIES','PEN',1,200),
(1008,104,'OFFICE SUPPLIES','PENCIL',2,400),
(1009,102,'ELECTRONICS','PHONE',3,2500),
(1010,105,'ELECTRONICS','LAPTOP',1,3000),
(1011,106,'FURNITURE','TABLE',2,400),
(1012,105,'OFFICE SUPPLIES','PEN',3,250);

--groupby
--group by clause 
select Product_Category,max(price) as highestprice from OrdersTB group by Product_Category;

--display customers and the total price for which they purchased
select customer_id,sum(price) as totalprice from OrdersTB group by customer_id;
select customer_id,min(price) as minprice from OrdersTB group by customer_id;

--having
--used with group by instead of where(purpose-filtering)
/*display customers and the total price only for customers having more than 3 orders*/

select customer_id,sum(price) as totalprice from OrdersTB group by customer_id having count(customer_id)>=3;

/*
Orderstb
1) find average price of each productsubcategory

2)total quantity of products sold for each productsubcategory

3)find the total revenue of each product category.   show only the product category with 
total revenue more than 1000.

4)calculate total price for eachproduct category 
and also include a subtotal for all categories contained.

5)calculate total price for each productcategory and subcategory and also include 
totals for all possible grouping levels

*/
select Product_Subcategory,avg(price) as avgprice from OrdersTB group by Product_Subcategory;
select Product_Subcategory,sum(quantity) as total_quan from OrdersTB group by Product_Subcategory;
select Product_Category,sum(price) as totalprice from OrdersTB group by Product_Category;
select Product_Category,sum(price) as totalprice from OrdersTB group by Product_Category having sum(price)>1000;
------------------
CREATE TABLE sales_tb (Id INT, Continent VARCHAR(50), Country VARCHAR(50),City VARCHAR(50),amount INT);

INSERT INTO sales_tb (Id, Continent, Country, City, amount) VALUES
(1,'Asia','India','Bangalore',1000),
(2,'Asia','India','Chennai',2000),
(3,'Asia','Japan','Tokyo',4000),
(4,'Asia','Japan','Hiroshima',5000),
(5,'Europe','United Kingdom','London',1000),
(6,'Europe','United Kingdom','Manchester',2000),
(7,'Europe','France','Paris',4000),
(8,'Europe','France','Cannes',5000);

SELECT * FROM sales_data;
drop table sales_data;
select*from sales_tb;

--group by with rollup
--used with group by for getting subtotals and grandtotals

select*from orderstb
select customer_id,sum(price) as totalprice
from orderstb
group by rollup(customer_id,price)

--group by with cube
--like rollup,but gives all possible combinations of subtotals
select customer_id,sum(price) as totalprice
from orderstb group by cube (customer_id,price)

select*from orderstb

select
     Product_Category,
     Product_Subcategory,
sum(quantity*price) as TotalSales
From OrdersTB
group by rollup(Product_Category,Product_Subcategory);

select*from OrdersTB

select
     Product_Category,
     Product_Subcategory,
sum(quantity*price) as TotalSales
From OrdersTB
group by cube(Product_Category,Product_Subcategory);

--VIEWS
--virtual tables
--it does not physically store data,but has all 
--functionalties of a table

select*from OrdersTB
--create
create view ELECTRONICS as
select*from OrdersTB where Product_Category='ELECTRONICS'

SELECT*FROM ELECTRONICS

select customer_id,Product_Subcategory from ELECTRONICS
where Price>2500

--alter
alter view  ELECTRONICS as
select*from OrdersTB where Product_Category in ('Electronics','Furniture')

select*from ELECTRONICS
drop view ELECTRONICS

--sql server catalog view
select*from sys.databases
select*from sys.tables
select*from sys.views
select*from sys.foreign_keys
select*from sys.key_constraints 
select*from sys.default_constraints 
select*from sys.check_constraints 

-----------------------------------------------
--(Nested queries):one query inside another query

--find names of customer who have atleast placed one order
select distinct name
from customers
join orders on cust_id=customer_id

select name from customers
where customer_id in(select cust_id from orders)

-- show all books and the number of times it was ordered
select*from books
select*from customers
sELECT*FROM orders
select b.title,(select count(*) from orders
where b.book_id=orders.b_id) as times_ordered
from books b

--show the most expensive book and all its detail from the books table
--show customers who have ordered the books with the highest price
--display the name of customer who have  ordered more than 1 book

select*from books
where price=(select max(price) from books);

select*from books 
SELECT C.name FROM Customers AS C
JOIN Orders AS O 
ON C.customer_id = O.cust_id
JOIN Books AS B 
ON O.b_id = B.book_id
WHERE B.price = (SELECT MAX(price) FROM Books);

select name from customers where customer_id in
(select cust_id from orders where b_id in 
(select book_id from books where price=
(select max(price)from books)))


select * from books
select * from orders
select * from customers

select cust_id from orders where b_id in 
(select book_id from books where price=
(select max(price)from books))

/*
Salestb
1) For each Country, show the total amount of orders placed.

2)List the total sales for every country and every city combination.

3)Find all countries where the combined sales amount is more than 6,000.

4)Create a report showing the total sales for every continent and country, 
as well as the subtotalsfor each continent and the grand total for all orders.
*/
SELECT*FROM sales_tb
SELECT country, SUM(amount) AS total_sales FROM sales_tb GROUP BY country;
SELECT country, city, SUM(amount) AS total_sales FROM sales_tb GROUP BY country, city;
SELECT country, SUM(amount) AS total_sales FROM sales_tb GROUP BY country having sum(amount)>6000;
select continent,country,sum(amount) as total_sales from sales_tb group by rollup (continent,country) 

/*
Sub Queries 
1)Display the names and cities of customers who have never placed an order.

2)List the titles of all books ordered by 'Alice Johnson'.

3)Which books have never been ordered? Show their title and author.

4)Show the name of the customer who ordered the cheapest book.

5)Display the authors whose books have been ordered at least once.
*/

SELECT name, city FROM customers WHERE customer_id NOT IN (SELECT cust_id FROM orders);

SELECT title FROM books WHERE book_id IN (SELECT b_id FROM orders WHERE cust_id = SELECT customer_id
FROM customers WHERE name = 'Bob Smith')); 

SELECT title,author FROM books WHERE book_id NOT IN (SELECT b_id FROM orders);

select name from customers 

SELECT DISTINCT author
FROM books
WHERE book_id IN (
    SELECT b_id FROM orders
);

alter table customers add age int;
select*from customers
update customers set age=25 where customer_id=101;
update customers set age=78 where customer_id=102;
update customers set age=15 where customer_id=103;
update customers set age=47 where customer_id=104;
update customers set age=52 where customer_id=105;

alter table customers add age_category varchar(50);

update customers set age_category='minor' where age<18
/*syntax:-
case
when cond*/

update customers set age_category=case
when age<18 then 'minor'
when age>18 and age<60 then 'adult'
else 'senior'
end
select*from customers

create table employees(id int primary key identity(1,1),firstname varchar(10),lastname varchar(50));
insert into employees values ('MUHAMMED','UMAIR'),('FATHIMA','SHERIN'),('MUHAMMED','AJMAL');
SELECT*FROM employees

--string operations and functions
--concatentaion
select firstname+lastname as fullname from employees;
select firstname+' '+lastname as fullname from employees;
select *, firstname+' '+lastname as fullname from employees;

--concat
select concat(firstname,' ',lastname) as fullname from employees;

alter table employees add full_name varchar(30);

update employees set full_name = CONCAT(firstname, ' ', lastname);

--upper,lower,length
select upper(firstname) as upper,
lower(lastname) as lower,
len(full_name) as length
from employees;

select*from employees

--replace 
select lastname,replace(lastname,'SHERIN','FATHIMA')AS replacedname
from employees;

--numerical functions 

alter table employees add salary decimal(8,2),experience int;
drop table employees
update employees set salary=case
when id=1 then 24500.78
when id=2 then 67000.98
when id=3 then 34000.54
end

select*from employees

update employees set experience=case
when id=1 then 10
when id=2 then 2
when id=3 then 0
end

select experience,round(salary,1)as round,
sqrt(experience) as sqrt,
power(experience,3) as power
from employees;

select*,round(price,0)as rounded_price from books;

create table student_marks(student_id int primary key identity(1,1),student_name varchar(20),subject_name varchar(20),marks int)
select*from student_marks
INSERT INTO student_marks VALUES
('Alice', 'Mathematics', 85),
('Bob', 'Mathematics', 90),
('Charlie', 'Mathematics', 78),
('Diana', 'Mathematics', 88),
('Eve', 'Mathematics', 92),
('Jakson', 'Mathematics', 90);

--Window functions
--rank
--dense_rank
--row_number
--lag
--lead

select*,rank()over(order by marks desc)as rank
from student_marks;
select*,dense_rank()over(order by marks desc)as dense_rank
from student_marks;
select*,row_number()over(order by marks desc)as row_number
from student_marks;

select*,rank()over(order by marks desc)as rank,
dense_rank()over(order by marks desc)as dense_rank,
row_number()over(order by marks desc)as row_number
from student_marks;

--ntile
select*,ntile(3)over(order by marks desc)as groups from student_marks;
select*,ntile(3)over(order by marks )as groups from student_marks;
select*,ntile(4)over(order by marks desc)as groups from student_marks;

select*,ntile(2)over(order by student_name desc)as groups from student_marks;
--lag
select*,lag(marks) over(order by marks)as previous_student_mark from student_marks where subject_name='Mathematics';
--lead
select*,lead(marks) over(order by marks)as next_student_mark from student_marks where subject_name='Mathematics';

INSERT INTO student_marks 
VALUES 
('Arya','Physics',100),
('Rahul','Physics',5),
('Bis','Economics',96);
select*from student_marks
drop table student_marks

--aggregate function as a window function
select*,avg(marks) over(partition by subject_name)as avg_marks from student_marks;
--cumulative total
select*,sum(marks)over (order by marks,student_id asc)as cumil_total from student_marks where subject_name='Mathematics';
select*,sum(marks)over (order by marks)as cumil_total from student_marks where subject_name='Mathematics';

--find highest marks from each subject
--find the difference between a students marks and the avg mark in the sub
--divide students into 4 quartiles based on marks
--divide students into 2 groups based on subjects
--for every student, display their marks, the minimum marks and the max marks for the subject.
--list all students and how their marks compare to their immediate neighbors (previous and next)

SELECT TOP 1 subject_name, marks
FROM student_marks
WHERE subject_name = 'Physics'
ORDER BY marks DESC;
SELECT TOP 1 subject_name, marks
FROM student_marks
WHERE subject_name = 'Economics'
ORDER BY marks DESC;
SELECT TOP 1 subject_name, marks
FROM student_marks
WHERE subject_name = 'Mathematics'
ORDER BY marks DESC;

select subject_name,max(marks) as highest_marks from student_marks group by subject_name;


SELECT *,marks - AVG(marks) OVER (PARTITION BY subject_name) AS diff_from_avg,avg(marks) over(partition by subject_name)as avg_marks from student_marks;

FROM student_marks;

select*,ntile(4)over(order by marks)as groups from student_marks;

select*,ntile(2)over(order by subject_name)as groups from student_marks;

SELECT*,
       MIN(marks) OVER (PARTITION BY subject_name) AS min_marks,
       MAX(marks) OVER (PARTITION BY subject_name) AS max_marks
FROM student_marks;


select*,lag(marks) over(order by marks)as previous_student_mark 
,lead(marks) over(order by marks)as next_student_mark from student_marks ;

create table sales_tb1(Product varchar(20),Region varchar(15),SalesAmount int);
insert into sales_tb1 values 
('ProductA', 'East', 1000),
('ProductB', 'West', 1500),
('ProductA', 'South', 800),
('ProductB', 'North', 1200),
('ProductA', 'West', 2000),
('ProductA', 'North', 10800);
select*from sales_tb1;

--pivot table
--data summarisation
select product,[East],[West],[North],[South]
from
(select*from sales_tb1)AS sourcetable
pivot
(sum(SalesAmount)for region in ([East],[West],[North],[South]))
as pivottable;

create table sales_tb2(ProductID int,ProductName varchar(30),SalesAmount decimal(10,2),SalesDate date)
select*from sales_tb2
insert into sales_tb2 values
(1, 'Product A', 1000, '2023-01-15'),
    (2, 'Product B', 1500, '2023-02-10'),
    (1, 'Product A', 800, '2023-01-25'),
    (2, 'Product B', 1200, '2023-02-20'),
	(1, 'Product A', 1000,   '2023-03-11'),
    (2, 'Product B', 1500, '2023-04-10'),
    (1, 'Product A', 800, '2023-05-12'),
    (2, 'Product B', 1200, '2023-01-30');
 
 select ProductName,[1] as January,[2] as February
 from
 (select productname,salesamount,datepart(month,SalesDate) as month from sales_tb2)as sourcetable 
 pivot
 (sum(salesamount)for month in([1],[2])) as pivottable

 --xml datatypes(Extensible Markup Language)
 create table xml_tb(product_id int primary key,product_details xml);
 select*from xml_tb
 insert into xml_tb values
 (1,'<Product> <name> Laptop </name> <price> 50000 </price> </Product>'),
 (2,'<Product> <name> Phone </name> <price> 5000 </price> </Product>');

 --query xml data
 select product_id,
 product_details.value('(/Product/name)[1]','varchar(20)') as productname,
 product_details.value('(/Product/price)[1]','int') as price
 from xml_tb;

 create table xml_tb1(product_id int primary key,product_details xml);

 insert into xml_tb1 values(1,'<Product><name>Laptop</name><name>Keyboard</name><price>50000</price></Product>'),
 (2,'<Product><name>Phone</name><name>Charger</name><price>5000</price></Product>');

 select*from xml_tb1

  select product_id,
 product_details.value('(/Product/name)[1]','varchar(20)') as productname1,
 product_details.value('(/Product/price)[1]','int') as price1,
 product_details.value('(/Product/name)[2]','varchar(20)') as productname2,
  product_details.value('(/Product/price)[2]','int') as price2

 from xml_tb1;

 --blob

 create table multimedia(id int primary key,image varbinary(max));
 select*from multimedia
 insert into multimedia values(1,'C:\Users\Radha Krishnan\Pictures\Screenshots\Screenshot 2024-10-22 110936.png')

 insert into  multimedia
 select 1,bulkcolumn
 from openrowset(BULK'C:\Users\Radha Krishnan\Pictures\Screenshots\Screenshot 2024-10-22 110936.png',single_blob)as image;

 select*from multimedia

 insert into multimedia
select 1,bulkcolumn
from openrowset(bulk'C:\bankt\banktransfer.jpeg',single_blob) as image;

select * from multimedia; 


select*from OrdersTB

with customersamount as(
select customer_id,sum(quantity*price) as totalprice
from OrdersTB group by customer_id)
select*from customersamount where totalprice>3000

/*create a cte that calculates the total quantity of products ordered by 
each customer , filter only the customers who have 
ordered more than 3 items in total*/

with customer_quantity as (select customer_id, SUM(quantity) as total_quantity
from OrdersTB group by customer_id)
select *from customer_quantity where total_quantity > 3;


create table employees1(emp_id int ,emp_name varchar(50),department varchar (20),salary int)
select*from employees1

insert into employees1 values
(1,'Alice','HR',40000),
(2,'Bob','IT',60000),
(3,'Carol','IT',75000),
(4,'David','Finance',50000)

with highsalary as 
(select emp_id,emp_name,salary 
from employees1
where salary>50000)
select*from highsalary

--cte with calculation

with salarylevelcte as(
select emp_name,salary,
case
when salary>=70000 then 'high'
when salary>=50000 then 'medium'
else 'low'
end as salary_level
from employees1)
select*from salarylevelcte

/*1.Show Only IT Department Employees
2.Filter Employees with Salary Between 40000 and 70000
3.Find Average Salary per Department*/

select*from employees1 where department='IT';
SELECT*FROM employees1 where salary between 40000 and 70000;
SELECT department, AVG(salary) AS avg_salary
FROM Employees1
GROUP BY department;

