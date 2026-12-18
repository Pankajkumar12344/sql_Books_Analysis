
-- create databse
create database onlinebookstore;
use onlinebookstore;
-- create tables
drop table if exists books_table ;
create table books(
    Book_ID serial primary key,
    Title varchar(100),
    Author varchar(100),
    Genre varchar(50),
    Published_Year int,
    Price numeric (10,2),
    Stock int
);
    
drop table if exists customers;
create table Customers (
    Customer_ID serial primary key,
    Name varchar (100),
    Email varchar (100),
    Phone varchar (15),
    City varchar(50),
    Country varchar(150)
    
);
drop table if exists orders;
create table orders (
      Order_ID serial primary key,
      Customer_ID int references customers(Customer_ID),
      Book_ID int references Books(Book_ID),
      Order_Date date,
      Quality int,
      Total_Amount numeric (10,2)
);

select * from books;
select * from customers;
select * from orders;

-- 1) Retriever all books in the  "Fiction" genre:
select 
*
from
books
where Genre = 'Fiction';
-- 2) find books published after the year 1950;

select *
from

books
where Published_Year>1950;

-- 3) list all customers from the canada:
select
*
from
customers
where Country = 'Canada';

-- 4) show orders placed in november 2023:
select * from orders
where Order_Date between '2023-11-01' and '2023-11-30';

-- 5) Retrieve the total stock of books available
select 
   sum(stock) as total_stock
   
from
     books;

-- 6) find the details of the most exoensives books;

select * 
from 
books
order by  Price  desc
limit 1;

-- 7 ) show all customer who ordered more than 1 quality of a books:
select * from orders
where Quantity >1;

-- 8 ) Retrieve all orders where the total amount exceeds $20:
select * from orders
where Total_Amount >20;


-- 9) List all genre available  in the books table:

select distinct Genre from books;

-- 10) find the books with the lowerst stock:

select * from books   order by Stock asc 
limit 1;

-- 11) calculate the total revenue generated from all orders:

select 
     round(sum(Total_Amount), 2) as revenue 
     
     
from 
      orders;
      
-- Advance query

-- 1) Retrieve the total number of books sold for each genre:
 select * from orders;
 
 select 
      b.Genre,
      sum(o.Quantity) as total_books_sold
 from
     orders o
join   
    books b  
  on o.Book_ID = b.Book_ID

group by b.Genre 
order by total_books_sold  desc;

-- 2) find the average price of the books in the "Fantasy" genre:
select 
     round(avg(Price), 2) as avg_price
from
 books
where Genre ="Fantasy"; 

-- 3)  List customers who have placed al least 2 orders:

select 
       o.Customer_ID, 
       c.Name,
       count(o.Order_ID) as Order_count
from 
       orders o
join
      customers c on
      o.Customer_ID =c.Customer_ID
    
group by  o.Customer_ID ,c.Name
having  count(o.Order_ID) >=2
order by  Order_count desc;
 
-- 4_ find the most frequently ordered book;
select o.Book_ID, b.Title, count(o.Order_ID) as order_count
from orders o 
join
  books b on  o.Book_ID = b.Book_ID
group by o.Book_ID, b.Title
order by  Order_count desc limit 1;

-- 5) show the top 3 most expensive books of "Fantasy" Genre:

select * from books
where Genre ="Fantasy"
order by Price desc
limit 3;

-- 6 ) Retrieve the total quantity of books sold by each author:

select
   b.Author,
   sum(o.Quantity) as Total_quantity
from
    orders o
join
    books b on b.Book_ID = o.Book_ID
group by  b.Author
order by b.Author desc;

-- 7) list the cities where customers who spend over $30 are located;

select distinct c.City , Total_Amount
from
   orders o
join  customers c on o.Customer_ID = c.Customer_ID
where o.Total_Amount> 30;   
 
 
 
-- 8)  find the customer who spent the most on orders;
select
       c.Customer_ID,
       c.Name, 
       round(sum(o.Total_Amount),2) as total_spend
 from 
	  orders o
join
    Customers c      
      on o.Customer_ID = c.Customer_ID
group by c.Customer_ID, c.Name
order by total_spend desc
limit 1;

-- 9) calculate the stock remaining after fulfuling all orders:
select 
     b.Book_ID, b.Title, b.Stock, coalesce(sum(o.Quantity),0)  as order_quantity , b.Stock- coalesce(sum(o.Quantity),0) as remaining_qantity 
from 
     books b
left join 
        orders o 
on  
     b.Book_ID = o.Book_ID
group by  b.Book_ID,b.Title, b.Stock;
    
-- coalesce is used to find the not available in order_quantity to get the zero value in quantity




    



    
    
      







   
    
    
 
      


     







