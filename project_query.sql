DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);

DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- Import Data into Books Table
COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock) 
FROM 'D:/Postgrey SQL/project 2/Books.csv' 
CSV HEADER;

--1 Import Data into Customers Table
COPY Customers(Customer_ID, Name, Email, Phone, City, Country) 
FROM 'D:/Postgrey SQL/project 2/Customers.csv' 
CSV HEADER;

--2 Import Data into Orders Table
COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount) 
FROM 'D:/Postgrey SQL/project 2/Orders.csv' 
CSV HEADER;

--3 Retrieve all books in the "fiction" genre:
Select * From  Books
Where Genre ='Fiction';

-- find books published after the year 1950:
SELECT * FROM Books
WHERE Published_Year > 1950;

-- List all customers from the Canada:
SELECT * FROM Customers
WHERE country= 'Canada';

-- 4) Show orders placed in november 2023:
SELECT * From Orders

WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';
--5) Retrieve the total stock of books available:
SELECT SUM(stock) AS Total_stock
FROM Books;

--6) Find  the details of the most expensive book:
Select * From  Books ORDER BY price DESC LIMIT 1;

--7) Show all customers who  ordered more than 1 quantity of a book:
SELECT * From customersorders;

-- 8) Retrieve all orders where the total amount exceeds $20:
SELECT * FROM Orders 
WHERE total_amount>20;



-- 9) List all genres available in the Books table:
SELECT DISTINCT genre FROM Books;


-- 10) Find the book with the lowest stock:
SELECT * FROM Books 
ORDER BY stock 
LIMIT 1;


-- 11) Calculate the total revenue generated from all orders:
SELECT SUM(total_amount) As Revenue 
FROM Orders;

--(Advanced Queries ):

--1) Retrieve the total number of books sold for each genre:

Select b.genre ,SUM(o.quantity) AS Total_Books_sold
FROM orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY b.genre; 

--2 ) Find the average price of books in the "fantasy" genre:
SELECT AVG (price) AS Average_price
FROM Books
WHERE Genre='Fantasy';

-- 3) List customers who have placed at least 2 orders:
Select customer_id, COUNT(order_id) AS order_count From orders
GROUP BY customer_id
HAVING COUNT(order_id)>=2;

-- 4) Find the most frequently ordered book:

SELECT Book_id, COUNT (Order_id) AS ORDER_COUNT FROM Orders
GROUP BY Book_id
ORDER BY ORDER_COUNT DESC LIMIT 5;

--5) SHOW the top 3 most expensive books of 'fantasy' genre:
SELECT * FROM Books 
WHERE genre ='Fantasy'
ORDER BY price DESC LIMIT 3;

-- 6) Retrieve the total  quantity of books sold by  each  author:
SELECT b.author , SUM(o.quantity) AS Total_Books_sold
FROM ORDERS o
JOIN books b ON o.book_id = b.book_id
GROUP BY AUTHOR

--7) LiST the cities where customers who spent over $30 are located:
SELECT DISTINCT c.city , total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.total_amount > 30;

--8) FIND THe customers who spent the most on orders:
 
 SELECT  c.customer_id, c.name, SUM(o.total_amount) AS Total_spent
 FROM orders o
 JOIN customers c ON o.customer_id = c.customer_id
 GROUP BY c.customer_id, c.name
 ORDER BY Total_spent DESC LIMIT 1;
 
-- 9) Calculate the stock  remainig after fulfilling all orders:
SELECT b.book_id ,b.title,b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity
FROM books b
LEFT JOIN orders o ON b.book_id =o.book_id
GROUP BY b.book_id;

SELECT b.book_id ,b.title,b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,
b.stock- COALESCE(SUM(o.quantity),0) AS Remaining_quantity
FROM books b
LEFT JOIN orders o ON b.book_id =o.book_id
GROUP BY b.book_id;