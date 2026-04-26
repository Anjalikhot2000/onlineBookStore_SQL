-- Basic Queries

-- 1) Retrieve all books in the fiction genre
select * from books where genre='Fiction';

-- 2) Find books published after the year 1950
select * from books where published_year>1950 order by published_year;

-- 3) List all customers from Canada
select * from customers where country='canada';

-- 4) Show order placed in november 2023
select * from orders where extract(month from order_date)=11 and extract(year from order_date)=2023;

-- 5) Retrieve total stocks of book available
select sum(stock) as total_stock from books;

-- 6) Find the details of most expensive book
select * from books where price=(select max(price) from books);

-- 7) Show all customers who ordered more than 1 quantity of a book  (assumed one customer can order many times)
select c.name, sum(o.quantity) as total_quantity
from customers c
join
orders o
on c.customer_id=o.order_id
group by c.Customer_ID
having sum(o.quantity)>1;

-- 8) Retrieve all orders where total amount exceed $20
select * from orders where total_amount>20;

-- 9) List all generes available in the books table
select distinct(genre) as Genres from books;

-- 10) Find the book with lowest stock
select * from books where stock=(select min(stock) from books);

-- 11) Calculate the total generated revenue from all orders
select sum(total_amount) as Amount_generated from orders;