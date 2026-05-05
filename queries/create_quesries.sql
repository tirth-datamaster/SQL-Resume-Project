CREATE DATABASE IF NOT EXISTS onlinebookstore;
USE onlinebookstore;

-- 1. create books table
DROP DATABASE IF EXISTS books;
CREATE TABLE IF NOT EXISTS books(
	book_id int primary key,
    title varchar(100),
    author varchar(100),
    genre varchar(100),
    publishes_year int, 
    price decimal(10,2),
    stock int
);
select * from books;


-- 2. create books table
DROP DATABASE IF EXISTS customers;
CREATE TABLE IF NOT EXISTS customers(
	customer_id int primary key,
    name varchar(100),
    email varchar(100),
    phone_number int,
    city varchar(50), 
    country varchar(100)
);
select * from customers;


-- 3. create orders table
CREATE TABLE orders(
	order_id int primary key,
    Customer_ID int,
    book_id int,
    Order_Date date,
    Quantity int,
    total_amount decimal(10,2)
);
select * from orders; 





