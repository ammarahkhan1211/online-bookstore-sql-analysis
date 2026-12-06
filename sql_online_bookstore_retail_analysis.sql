create database library ;
use library ;

-- -- importing dataset from excel 

select *from books ;
select *from customers ;
select *from orders ;



-- -- retrieve all the books in the fiction genre 

select * from books 
where genre = "fiction" ;


-- -- find books published after the year 1950 

select Title , published_year from books 
where published_year > 1950 ;

-- -- list all customers from canada 

 
select * from customers 
where country = "canada" ;
 
 
-- -- show orders placed in november 2023 

select *from orders 
where year(order_date) = 2023 
and month(order_date) = 11 ;
 
 
-- -- retrieve the total stock of books available 
 
select Title , sum(stock) from books
group by title ;
 

-- -- find the detail of the most expensive book 
 
select * from books
where price = (select max(price) from books) ;
 
 
-- show all customers  who ordered more than 1 qunatity of book
 
select name , o.customer_id, sum(quantity) as total_qty  from orders o 
join customers c on c.customer_id = o.customer_id 
group by name , customer_id
having total_qty > 1 ;
 
 
 -- retrieve all orders where total amount exceeds 20 
 
select *from orders 
where total_amount > 20 ;
 
 
 
 -- list all genres avaialable in book table 
 
 select distinct(genre)  from books ;
 
 -- find the book the lowest stock 
 
 select *from books 
 order by stock asc 
 limit 1 ;
 
 select *from books 
 where stock = (select min(stock) from books) ;
 
 
 -- -- -- -- -- -- -- calculate the total revenue generated from all orders -- -- -- 
 
 select sum(total_amount) from orders ;


-- -- retrieve the total number of books sold for each genre 

select sum(quantity) as book_sold,  genre from orders o 
join books b 
on b.book_id = o.book_id 
group by genre ;


-- -- find the average price of books in the fantasy genre

select avg(price) from books 
where genre = "fantasy" ;


-- -- list customer who have placed at least 2 orders

select name , o.customer_id, count(o.order_id) ordr from orders o 
join customers c 
on o.customer_id = c.customer_id
group by o.customer_id, name 
having ordr >= 2 
order by ordr desc ;


-- -- Find customers who have spent more than $100 in total across all their orders.

select  name , sum(total_amount) total_spending , o.customer_id from orders o 
join customers c on o.customer_id = c.customer_id
group by o.customer_id , name
having total_spending > 100 ;


-- -- find the most frequently ordered book

select Title , author, o.book_id , sum(quantity) as frequency from books b
join orders o on b.book_id = o.book_id 
group by Title, Author, o.book_id 
order by frequency desc
limit 1  ;


-- -- show the top 3 most expensive book of fantasy genre 

select Title , Genre, Price from books 
where Genre = "Fantasy" 
order by price desc 
limit 3 ;


-- -- retrieve the total quantity of books sold by each author

select author , sum(quantity) from orders o
join books b 
on b.book_id = o.book_id
group by author;


-- list the cities where customer who spent over $30 are located

select c.customer_id, name, city, sum(total_amount) total from customers c 
join orders o 
on c.customer_id = o.customer_id
group by c.customer_id , name, city
having total > 30 ;


-- find the customer who spent the most on orders

select o.customer_id, name, sum(total_amount) total from orders o 
join customers c 
on o.customer_id = c.customer_id 
group by customer_id , name 
order by total desc
limit 1 ;


-- calculate the stock remaining after fulfilling all orders 

select Title , stock , coalesce(sum(quantity),0) as total_sold, stock - coalesce(sum(quantity),0) as remaining_stock from books b
left join orders o on b.book_id = o.book_id
group by title , stock ;

 
 
 
 
 
 
 
 
 
 
 


