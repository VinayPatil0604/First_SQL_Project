DROP TABLE IF EXISTS Books;

-- Books Dataset
CREATE TABLE Books(
       Book_ID INT PRIMARY KEY,
	   Title VARCHAR(100),
	   Author VARCHAR (50),
	   Genre VARCHAR(50),
	   Published_Year INT, 
	   Price NUMERIC(5,2), 
	   Stock INT
	   );

COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'D:\SQL\PostgreSQL\Project\Books.csv'
DELIMITER ','
CSV HEADER;

SELECT * FROM Books;

DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers(
		Customer_ID INT PRIMARY KEY, 
		Name VARCHAR(100),
		Email VARCHAR(100), 
		Phone INT,	
		City VARCHAR(100),
		Country VARCHAR(100)
);

COPY Customers(Customer_ID, Name, Email, Phone, City, country)
FROM 'D:\SQL\PostgreSQL\Project\Customers.csv'
DELIMITER ','
CSV HEADER;

SELECT * FROM Customers;

DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders(
	   Order_ID INT,
	   Customer_ID INT,
	   Book_ID INT,
	   Order_Date DATE, 
	   Quantity INT, 
	   Total_Amount NUMERIC(5,2)
	   );

COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_amount)
FROM 'D:\SQL\PostgreSQL\Project\Orders.csv'
DELIMITER ','
CSV HEADER;

SELECT * FROM Orders;

-- Basic Queries
-- 1) Retieve all books in the 'Fiction' Genre:
SELECT * FROM Books 
WHERE Genre = 'Fiction' ;

-- 2) Retrieve all the books published after the  year 1950:
SELECT * FROM Books
WHERE published_year >1950 ORDER BY published_year;

-- 3) Retrive all customers from 'Canada'
SELECT * FROM Customers
WHERE Country = 'Canada';

-- 4) Show the Order Placed in 'November - 2023' 
SELECT * FROM Orders
WHERE Order_date BETWEEN '2023-11-01' AND '2023-11-30'

-- 5) Retrieve the total stock of Bokks available
SELECT SUM(stock) AS Total_stock
FROM Books;

-- 6) Find the Details of the Most expensive book
SELECT * FROM Books
ORDER BY Price DESC LIMIT 1;

-- 7) Show all customers who started more than 1 quantity of book:
SELECT * FROM Orders 
WHERE quantity > 1 ORDER BY quantity;

-- 8) Retrieve all the orders where the total amount exceeds $20
SELECT * FROM Orders
WHERE Total_amount > 20 ORDER BY Total_amount;

-- 9) List all the Genre Available in the Books table:
SELECT DISTINCT Genre FROM Books;

-- 10) Find the Book with the Lowest stock
SELECT * FROM Books
ORDER BY Stock LIMIT 1;

-- 11) Calculate the Total revenue generated from all orders:
SELECT SUM(Total_amount) AS Revenue
FROM Orders;

-- ADvanced Queries
-- 1)Retrieve total number of books sold for each genre:
SELECT b.genre, SUM(O.quantity) AS Total_books_sold
FROM Books b
JOIN Orders O ON O.book_id = b.Book_ID
GROUP BY Genre;

-- 2) Find the Average price of the Book in the 'Fantasy' genre:
SELECT AVG(Price) AS Avg_price
FROM Books 
WHERE Genre = 'Fantasy';

-- 3) List customers who have placed at least 2 orders
SELECT O.customer_id, c.name, COUNT(O.Order_id) AS Order_count 
FROM Orders o
JOIN Customers C ON O.customer_id = C.customer_ID
GROUP BY O.customer_id, C.name
HAVING COUNT (Order_ID) >=2 ORDER BY Order_count ASC;

-- 4) Find the Most frequently ordered Book
SELECT b.Book_ID, b.title, COUNT (o.Order_ID) AS Order_Count
FROM Orders O
JOIN Books B ON O.book_Id = b.book_id
GROUP BY b.Book_ID ORDER BY Order_count DESC LIMIT 1;

-- 5) Show the top 3 Most expensive books of 'Fantasy' Genre:
SELECT * FROM Books 
WHERE genre = 'Fantasy'
ORDER BY Price DESC LIMIT 3;

-- 6) Retrieve the total quantity of Books Sold by each author:
SELECT b.author, SUM(quantity) AS Total_books_sold
FROM orders o
JOIN books b ON b.book_id = o.book_id
GROUP BY b.Author;

-- 7) List the cities where customer who spent over $30:
SELECT DISTINCT C.city, o.total_amount
FROM Orders O
JOIN Customers C ON O.customer_id = C.customer_id
WHERE total_amount > 30
ORDER BY total_amount ASC;

-- 8) Find the customers who spent the most on orders;
SELECT c.customer_id, C.name, SUM(o.total_amount) AS Total_spent
FROM Orders O
JOIN Customers C ON c.customer_id  = O.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC;

-- 9) Calculate the stock remaining after fulfilling all orders:
SELECT b.book_ID, b.title, b.stock,
COALESCE(SUM(o.quantity),0) AS Order_qty,
b.stock - COALESCE(SUM(o.quantity),0) AS Remaining_stock
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id ORDER BY b.book_id;

SELECT * FROM Orders
SELECT * FROM books






