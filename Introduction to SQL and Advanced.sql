##Question 1 : Explain the fundamental differences between DDL, DML, and DQL commands in SQL. Provide one example for each type of command. 
#DDL (Data Definition Language): Used to define or modify database structure.Example: `CREATE TABLE employees (id INT, name VARCHAR(50));`
#DML (Data Manipulation Language):Used to insert, update, or delete data. Example: `INSERT INTO employees VALUES (1, 'Akshay');`
#DQL (Data Query Language):** Used to retrieve data from the database.Example:* `SELECT * FROM employees;`

##Question 2 : What is the purpose of SQL constraints? Name and describe three common types of constraints, providing a simple scenario where each would be useful. 
#-->Purpose of SQL Constraints:SQL constraints are rules applied to table columns to ensure the accuracy, validity, and integrity of the data in the database.
#Common Types of Constraints:PRIMARY KEY – Ensures each record in a table is unique and not null.Example: In an employees table, emp_id can be a primary key to uniquely identify each employee.
#FOREIGN KEY – Maintains referential integrity between two tables.Example: In a salary table, emp_id can be a foreign key referencing employees(emp_id) to ensure the salary belongs to an existing employee.
#NOT NULL – Ensures a column cannot have null values.Example: In a students table, the name column should be NOT NULL so every student must have a name.

##Question 3 :  Explain the difference between LIMIT and OFFSET clauses in SQL. How would you use them together to retrieve the third page of results, assuming each page has 10 records? 
#-->Difference:LIMIT specifies the maximum number of records to return.
#OFFSET specifies the number of records to skip before starting to return rows.
#Using Together (for 3rd page, 10 records per page):
use world;
SELECT * FROM city
LIMIT 10 OFFSET 20;

##Question 4 : What is a Common Table Expression (CTE) in SQL, and what are its main benefits? Provide a simple SQL example demonstrating its usage.
#-->Common Table Expression (CTE):A CTE is a temporary, named result set defined within a SQL statement using the WITH clause. It helps make complex queries easier to read and manage.
#Main Benefits:Improves readability of complex queries.
#Allows reuse of the result within the same query.
#Supports recursive queries (useful for hierarchical data).
#Example
with high_population as ( select Name, Population from city where population >100000)
select * from high_population order by population desc;

##Question 5 : Describe the concept of SQL Normalization and its primary goals. Briefly explain the first three normal forms (1NF, 2NF, 3NF). 
#-->SQL Normalization:Normalization is the process of organizing data in a database to reduce redundancy and improve data integrity.
#Primary Goals:Eliminate duplicate data.Ensure data dependencies are logical.Make the database efficient and consistent.
#Normal Forms:
#First Normal Form (1NF):Each column holds atomic (indivisible) values.No repeating groups or arrays.Example: A student table should not have multiple phone numbers in one column.
#Second Normal Form (2NF):Must be in 1NF.All non-key columns must depend on the entire primary key, not just part of it.Example: In a table with a composite key (student_id, course_id), the student_name should not depend only on student_id.
#Third Normal Form (3NF):Must be in 2NF.No transitive dependency (non-key columns should not depend on other non-key columns).Example: If student_id → department_id → department_name, then department_name should be moved to a separate table.

##Question 6 :  Create a database named ECommerceDB and perform the following tasks:
CREATE DATABASE ECommerceDB;
USE ECommerceDB;

CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL UNIQUE,
    CategoryID INT,
    Price DECIMAL(10,2) NOT NULL,
    StockQuantity INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID));

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
INSERT INTO Categories (CategoryID, CategoryName) VALUES
(1, 'Electronics'),
(2, 'Books'),
(3, 'Home Goods'),
(4, 'Apparel');

INSERT INTO Products (ProductID, ProductName, CategoryID, Price, StockQuantity) VALUES
(101, 'Laptop Pro', 1, 1200.00, 50),
(102, 'SQL Handbook', 2, 45.50, 200),
(103, 'Smart Speaker', 1, 99.99, 150),
(104, 'Coffee Maker', 3, 75.00, 80),
(105, 'Novel : The Great SQL', 2, 25.00, 120),
(106, 'Wireless Earbuds', 1, 150.00, 100),
(107, 'Blender X', 3, 120.00, 60),
(108, 'T-Shirt Casual', 4, 20.00, 300);

INSERT INTO Customers (CustomerID, CustomerName, Email, JoinDate) VALUES
(1, 'Alice Wonderland', 'alice@example.com', '2023-01-10'),
(2, 'Bob the Builder', 'bob@example.com', '2022-11-25'),
(3, 'Charlie Chaplin', 'charlie@example.com', '2023-03-01'),
(4, 'Diana Prince', 'diana@example.com', '2021-04-26');

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(1001, 1, '2023-04-26', 1245.50),
(1002, 2, '2023-10-12', 99.99),
(1003, 1, '2023-07-01', 145.00),
(1004, 3, '2023-01-14', 150.00),
(1005, 4, '2023-09-24', 120.00),
(1006, 2, '2023-06-19', 20.00);


##Question 7 : Generate a report showing CustomerName, Email, and the TotalNumberofOrders for each customer. Include customers who have not placed any orders, in which case their TotalNumberofOrders should be 0. Order the results by CustomerName.
SELECT 
    c.CustomerName,
    c.Email,
    COUNT(o.OrderID) AS TotalNumberOfOrders
FROM 
    Customers c
LEFT JOIN 
    Orders o 
ON 
    c.CustomerID = o.CustomerID
GROUP BY 
    c.CustomerName, c.Email
ORDER BY 
    c.CustomerName;

##Question 8 :  Retrieve Product Information with Category: Write a SQL query to display the ProductName, Price, StockQuantity, and CategoryName for all products. Order the results by CategoryName and then ProductName alphabetically.
SELECT 
    p.ProductName,
    p.Price,
    p.StockQuantity,
    c.CategoryName
FROM 
    Products p
JOIN 
    Categories c 
ON 
    p.CategoryID = c.CategoryID
ORDER BY 
    c.CategoryName, 
    p.ProductName;

##Question 9 : Write a SQL query that uses a Common Table Expression (CTE) and a Window Function (specifically ROW_NUMBER() or RANK()) to display the CategoryName, ProductName, and Price for the top 2 most expensive products in each CategoryName.
WITH RankedProducts AS (
    SELECT 
        c.CategoryName,
        p.ProductName,
        p.Price,
        ROW_NUMBER() OVER (PARTITION BY c.CategoryName ORDER BY p.Price DESC) AS rank_no
    FROM 
        Products p
    JOIN 
        Categories c 
    ON 
        p.CategoryID = c.CategoryID
)
SELECT 
    CategoryName,
    ProductName,
    Price
FROM 
    RankedProducts
WHERE 
    rank_no <= 2
ORDER BY 
    CategoryName, Price DESC;


#Question 10 : You are hired as a data analyst by Sakila Video Rentals, a global movie rental company. The management team is looking to improve decision-making by analyzing existing customer, rental, and inventory data. Using the Sakila database, answer the following business questions to support key strategic initiatives. 
#Tasks & Questions: 
#1. Identify the top 5 customers based on the total amount they’ve spent. Include customer name, email, and total amount spent. 
#2. Which 3 movie categories have the highest rental counts? Display the category name and number of times movies from that category were rented. 
#3. Calculate how many films are available at each store and how many of those have never been rented. 
#4. Show the total revenue per month for the year 2023 to analyze business seasonality. 
#5. Identify customers who have rented more than 10 times in the last 6 months.
use sakila;
#Top 5 Customers by Total Amount Spent
SELECT 
    c.first_name, c.last_name AS CustomerName,
    c.email,
    SUM(p.amount) AS TotalSpent
FROM 
    customer c
JOIN 
    payment p ON c.customer_id = p.customer_id
GROUP BY 
    c.customer_id, c.first_name, c.last_name, c.email
ORDER BY 
    TotalSpent DESC LIMIT 5;

#Top 3 Movie Categories by Rental Count
SELECT 
    cat.name AS CategoryName,
    COUNT(r.rental_id) AS RentalCount
FROM 
    category cat
JOIN 
    film_category fc ON cat.category_id = fc.category_id
JOIN 
    inventory i ON fc.film_id = i.film_id
JOIN 
    rental r ON i.inventory_id = r.inventory_id
GROUP BY 
    cat.name
ORDER BY 
    RentalCount DESC
LIMIT 3;
#Films Available and Never Rented per Store
SELECT 
    s.store_id,
    COUNT(i.inventory_id) AS TotalFilms,
    SUM(CASE WHEN r.rental_id IS NULL THEN 1 ELSE 0 END) AS NeverRentedFilms
FROM 
    store s
JOIN 
    inventory i ON s.store_id = i.store_id
LEFT JOIN 
    rental r ON i.inventory_id = r.inventory_id
GROUP BY 
    s.store_id;
#Total Revenue per Month for 2023
SELECT 
    DATE_FORMAT(p.payment_date, '%Y-%m') AS Month,
    SUM(p.amount) AS TotalRevenue
FROM 
    payment p
WHERE 
    YEAR(p.payment_date) = 2023
GROUP BY 
    DATE_FORMAT(p.payment_date, '%Y-%m')
ORDER BY 
    Month;
#Customers Who Rented More Than 10 Times in the Last 6 Months
SELECT 
    c.customer_id,
    c.first_name, c.last_name AS CustomerName,
    COUNT(r.rental_id) AS TotalRentals
FROM 
    customer c
JOIN 
    rental r ON c.customer_id = r.customer_id
WHERE 
    r.rental_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
GROUP BY 
    c.customer_id, c.first_name, c.last_name
HAVING 
    COUNT(r.rental_id) > 10
ORDER BY 
    TotalRentals DESC;

