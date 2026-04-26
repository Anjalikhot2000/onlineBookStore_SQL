-- create database
create database onlineBookstore;

-- use onlinebookstore
use onlinebookstore;

-- create books table
create table if not exists books(Book_ID int primary key,
Title	varchar(100),	
Author	varchar(100),	
Genre	varchar(100),	
Published_Year	int,	
Price	numeric(10,2),	
Stock	int	);

-- create customers table
create table if not exists customers(Customer_ID int primary key,
Name	varchar(100),	
Email	varchar(100),	
Phone	bigint,	
City	varchar(50),	
Country	varchar(50));

-- create orders table
create table if not exists orders(Order_ID	int	primary key,
Customer_ID	int,	
Book_ID	int,	
Order_Date date,	
Quantity int,	
Total_Amount numeric(10,2),
foreign key (customer_id) references customers(customer_id),
foreign key(book_id) references books(book_id));


-- Inserted records using csv files using query toolbar
-- Retrieve data
select * from books;
select * from customers;
select * from orders;
