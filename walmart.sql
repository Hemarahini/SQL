CREATE DATABASE walmart;
USE walmart;
SELECT*FROM sales;

DESC sales;

ALTER TABLE sales CHANGE `Customer type` customer_type VARCHAR(50);
ALTER TABLE sales CHANGE `Invoice ID` Invoice_ID VARCHAR(60);
ALTER TABLE sales CHANGE `Product line` Product_line CHAR(60);
ALTER TABLE sales CHANGE `Unit price` Unit_price DECIMAL(10,2);
ALTER TABLE sales CHANGE `gross margin percentage` Gross_margin_percentage DECIMAL(10,2);
ALTER TABLE sales CHANGE `gross_name` Gross_margin DECIMAL(10,2);
ALTER TABLE sales CHANGE `Tax 5%` Tax_5 DECIMAL(10,2);

SELECT customer_type
FROM sales;

/* Add a new column named `time_of_day` to give insight of sales in
the Morning,
Afternoon and Evening. This will help answer the question on which part
of the day most sales are made. */

ALTER TABLE sales ADD COLUMN time_of_day VARCHAR(100);
SELECT Time,
CASE 
    WHEN Time BETWEEN '00:00:00' AND '12:00:00' THEN 'Morning'
    WHEN Time BETWEEN '12:01:00' AND '16:00:00' THEN 'Afternoon'
ELSE
    'Evening'
END AS times
FROM sales;

UPDATE sales
SET time_of_day = (CASE
       WHEN Time BETWEEN '00:00:00' AND '12:00:00' THEN 'Morning'
    WHEN Time BETWEEN '12:01:00' AND '16:00:00' THEN 'Afternoon'
ELSE
    'Evening'
END);

ALTER TABLE sales
MODIFY COLUMN time_of_day VARCHAR(100) AFTER Time;

/* Add a new column named `day_name` that contains the extracted
days of the week on which the given transaction took place (Mon,
Tue, Wed, Thur, Fri).*/

ALTER TABLE sales ADD COLUMN day_name VARCHAR(100);

SELECT Date, dayname(Date)
FROM sales;

UPDATE sales
SET day_name=dayname(Date);

ALTER TABLE sales MODIFY COLUMN day_name VARCHAR(100) AFTER Date;

SELECT*FROM sales;

ALTER TABLE sales ADD COLUMN month_name VARCHAR(50);

SELECT Date,Monthname(Date)
FROM sales;

UPDATE sales
SET month_name=Monthname(Date);

ALTER TABLE sales MODIFY COLUMN month_name VARCHAR(50) AFTER day_name;

-- How many unique cities does the data have? 

SELECT DISTINCT city
FROM sales;

-- In which city is each branch?  

SELECT DISTINCT city,branch
FROM sales;

-- product analysis
-- how unique products are in the data

SELECT COUNT(DISTINCT Product_line) AS 'UNIQUE PRODUCT LINE'
FROM sales;

-- Most commonly used payment method 

SELECT MAX(DISTINCT Payment) AS 'most commonly used payment method'
FROM sales;

-- Most selling product line

SELECT SUM(Quantity) AS 'Quantity',
	    Product_line
FROM sales
GROUP BY Product_line
ORDER BY SUM(Quantity) DESC
LIMIT 1;

-- Total revenue by month

SELECT month_name,SUM(Quantity*Unit_price) AS 'Total sales'
FROM sales
GROUP BY month_name
ORDER BY SUM(Quantity*Unit_price) DESC
LIMIT 1;

SELECT DISTINCT month_name
FROM sales;

-- Which month had the largest cogs

SELECT month_name, ROUND(SUM(cogs),2) AS 'COGS'
FROM sales
GROUP BY month_name
ORDER BY ROUND(SUM(cogs),2) DESC
LIMIT 1;

-- Which product line has the highest revenue

SELECT Product_line,SUM(Quantity*Unit_price) AS 'highest selling product line'
FROM sales
GROUP BY Product_line
ORDER BY SUM(Quantity*Unit_price) DESC
LIMIT 1; 

-- What is the city with largest revenue

SELECT Branch,City,SUM(Unit_price*Quantity) AS'City with high revenue'
FROM sales
GROUP BY Branch,City
ORDER BY SUM(Unit_price*Quantity) DESC
LIMIT 1;

-- which product line has the highest VAT

SELECT Product_line,ROUND(AVG(Tax_5),2) AS 'Product line with high VAT'
FROM sales 
GROUP BY Product_line
ORDER BY ROUND(AVG(Tax_5),2) DESC
LIMIT 1;

SELECT ROUND(AVG(cogs),2)
FROM sales;

ALTER TABLE sales ADD COLUMN Status_productline VARCHAR(50);

SELECT Product_line,
CASE 
    WHEN ROUND(AVG(cogs),2) > 307.59 THEN 'Good'
ELSE 'Bad'
END AS 'Good/Bad'
FROM sales
GROUP BY Product_line;



	


    


     


