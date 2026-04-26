-- Advanced Queries

-- 1) Retrieve the total number of books sold for each genre
select b.genre, sum(o.quantity) as total_books_sold
from books b
join orders o
on b.book_id=o.book_id
group by b.genre;


-- 2) Find the average price of books in the Fantasy genre
select avg(price) as Avg_price_fantasy from books where genre='Fantasy';

-- 3)List customers who have placed atleast 2 orders
select c.name, count(c.customer_id) as number_times_order_placed
from customers c
join orders o
on c.Customer_ID=o.Customer_ID
group by c.Customer_ID
having count(c.customer_id)>=2;

-- 4) Find most frequently ordered book
select b.title, count(o.order_id) as Max_qty
from books b
join orders o
on b.book_id=o.book_id
group by b.book_id
order by count(o.order_id) desc limit 1;


-- 5) Top 3 most expensive books of 'fantasy' genre
select title,price,genre from books where genre='Fantasy' order by price desc limit 3;

-- 6) Retrieve the total quantity of books sold by each author
select b.author,sum(o.quantity) as books_sold
from books b
join orders o
on b.book_id=o.book_id
group by b.author;

-- 7) List the cities where customers who spent over $30 are located
select c.city,sum(o.Total_Amount) as Amount_spent
from customers c
join orders o
on
c.customer_id=o.customer_id
group by c.city
having Amount_spent>30;

-- 8) Find the customer who spent the most on orders;
select c.name, sum(o.total_amount) as Amount_spent
from orders o
join customers c
on c.Customer_ID=o.Customer_ID
group by c.Customer_ID order by sum(o.Total_Amount) desc limit 1;

-- 9) Calculate the stock remaining after fulfilling all orders
select b.book_id, b.title,b.stock as total_stock,sum(o.quantity) as books_sold, b.stock-sum(o.quantity) as Remaining_stock
from books b
join orders o
on b.book_id=o.book_id
group by b.book_id;



