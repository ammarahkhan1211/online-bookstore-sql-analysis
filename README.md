# Online Bookstore – SQL Data Analysis

## Project Overview
This project explores an online bookstore database using MySQL. The objective is to analyse book inventory, customer behaviour, order patterns and revenue through SQL queries.

## Tools Used
- MySQL
- MySQL Workbench

## Dataset and Data Import

The dataset was initially provided in Excel format. I imported the data into MySQL Workbench to create and work with the bookstore database.

The database contains three tables:

- **Books:** Book details, authors, genres, prices and stock.
- **Customers:** Customer names, locations and countries.
- **Orders:** Order dates, quantities and order amounts.

## Tools Used
- Microsoft Excel – Initial dataset
- MySQL Workbench – Database creation, data import and SQL analysis

## Business Questions Explored

### Book Analysis
1. Retrieve all books in the fiction genre.
2. Find books published after 1950.
3. Identify the most expensive book.
4. Find the average price of fantasy books.
5. Retrieve the top 3 most expensive fantasy books.
6. Identify available genres.

### Customer Analysis
1. List customers from Canada.
2. Find customers who placed at least 2 orders.
3. Identify customers who spent more than $100.
4. Find the customer who spent the most.
5. Identify cities where customers spent more than $30.

### Sales and Order Analysis
1. Retrieve orders placed in November 2023.
2. Calculate total revenue.
3. Find the total quantity of books sold by genre.
4. Calculate books sold by each author.
5. Identify the most frequently ordered book.

### Inventory Analysis
1. Calculate total available stock.
2. Identify books with the lowest stock.
3. Calculate remaining stock after fulfilling orders.

## SQL Concepts Applied
- SELECT and WHERE
- ORDER BY and LIMIT
- GROUP BY and HAVING
- Aggregate Functions (SUM, AVG, COUNT, MIN, MAX)
- INNER JOIN and LEFT JOIN
- Subqueries
- DISTINCT
- COALESCE

## Project Files
- `sql_online_bookstore_retail_analysis.sql` – SQL queries used for the analysis.

## Learning Outcome
This project helped me practise SQL queries and apply database concepts to practical business questions involving sales, customers and inventory.
