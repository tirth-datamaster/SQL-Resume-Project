-- Advance Queries

-- 1) Retrieve the total number of books sold for each genre.
SELECT b.genre, sum(o.Quantity) as total_books_sold
FROM books as b
INNER JOIN orders as o
ON b.book_id = o.book_id
GROUP BY b.genre;

-- 2) Find the average price of books in the "Fantasy" genre.
SELECT AVG(price)
FROM books
WHERE genre = 'Fantasy';

-- 3) List customers who have placed at least 2 orders.
SELECT c.name, sum(o.quantity)
FROM customers as c 
INNER JOIN orders as o
ON c.customer_id = o.customer_id
GROUP BY c.name
HAVING sum(o.quantity) >= 2
ORDER BY sum(o.quantity) ASC;

-- 4) Find the most frequently ordered book.
-- 5) Show the top 3 most expensive books of 'Fantasy' Genre.
-- 6) Retrieve the total quantity of books sold by each author.
-- 7) List the cities where customers who spent over $30 are located.
-- 8) Find the customer who spent the most on orders.
-- 9) Calculate the stock remaining after fulfilling all orders.