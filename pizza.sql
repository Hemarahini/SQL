CREATE SCHEMA `Pizzasales`;
CREATE DATABASE Pizza;
USE Pizza;
CREATE TABLE pizza_sales ( sale_id INT AUTO_INCREMENT PRIMARY KEY,   
sale_date DATE NOT NULL,
pizza_type VARCHAR(50) NOT NULL,   
size VARCHAR(20),   
quantity INT, 
price   DECIMAL(10, 2), 
location VARCHAR(50) );  

DESC pizza_sales;

INSERT INTO pizza_sales (sale_date, pizza_type, size, quantity, price, location)  
VALUES   
('2024-01-01', 'Pepperoni', 'Small', 5, 8.99, 'New York'),   
('2024-01-01', 'Pepperoni', 'Medium', 3, 12.99, 'New York'),  
('2024-01-02', 'Margherita', 'Large', 2, 15.99, 'New York'),   
('2024-01-02', 'BBQ Chicken', 'Small', 4, 9.99, 'Chicago'),   
('2024-01-03', 'Vegetarian', 'Large', 6, 14.99, 'Los Angeles'),  
('2024-01-04', 'Pepperoni', 'Small', 7, 8.99, 'Chicago'),   
('2024-01-05', 'BBQ Chicken', 'Medium', 2, 13.99, 'Los Angeles'),  
('2024-01-06', 'Margherita', 'Small', 8, 7.99, 'New York'),   
('2024-01-07', 'Vegetarian', 'Medium', 3, 12.99, 'Chicago'),   
('2024-01-08', 'Pepperoni', 'Large', 1, 15.99, 'Los Angeles'),  
('2024-01-09', 'BBQ Chicken', 'Large', 2, 17.99, 'New York'),  
('2024-01-10', 'Vegetarian', 'Small', 5, 9.99, 'Chicago');  

SELECT*FROM pizza_sales;

-- 1. Total sales amount by pizza type  

SELECT pizza_type,SUM(price) AS 'TOTAL SALES'
FROM pizza_sales
GROUP BY pizza_type
ORDER BY SUM(price) DESC;

-- 2. Average price of each pizza type  

SELECT pizza_type,ROUND(AVG(price),3) AS 'AVERAGE PRICE'
FROM pizza_sales
GROUP BY pizza_type
ORDER BY AVG(price);

-- 3. Total quantity sold by location   

SELECT location,COUNT(quantity) AS 'TOTAL COUNT'
FROM pizza_sales
GROUP BY location
ORDER BY COUNT(quantity) DESC;

-- 4. Total sales amount by size   

SELECT size,SUM(price) AS 'TOTAL SALES'
FROM pizza_sales
GROUP BY size
ORDER BY SUM(price) DESC;

-- 5. Total sales amount by pizza type and size   

SELECT pizza_type,size,SUM(price) AS 'TOTAL SALES'
FROM pizza_sales
GROUP BY pizza_type,size
ORDER BY pizza_type,size;

-- 6. Total sales amount by month   

SELECT monthname(sale_date),SUM(price) AS 'TOTAL SALES'
FROM pizza_sales
GROUP BY monthname(sale_date)
ORDER BY monthname(sale_date);

-- 7. Total sales amount by location and pizza type   

SELECT location,pizza_type,SUM(price) AS 'TOTAL SALES'
FROM pizza_sales
GROUP BY location,pizza_type
ORDER BY location,pizza_type;

-- 8. Count of sales by pizza type   

SELECT pizza_type,COUNT(quantity) AS 'TOTAL SALES'
FROM pizza_sales
GROUP BY pizza_type
ORDER BY pizza_type;

-- 9. Total sales amount categorized by price range   


-- 10. Total sales amount by pizza type with a minimum of 5 pizzas sold   

SELECT pizza_type,SUM(price) AS 'TOTAL SALES'
FROM pizza_sales
WHERE quantity>5
GROUP BY pizza_type
ORDER BY SUM(price);

-- 11. Total sales amount by size and location   

SELECT location,size,SUM(price) AS 'TOTAL SALES'
FROM pizza_sales
GROUP BY location,size
ORDER BY location,size;

-- 12. Average quantity sold by pizza type  

SELECT pizza_type,ROUND(AVG(quantity),0) AS 'AVERAGE QUANTITY'
FROM pizza_sales
GROUP BY pizza_type
ORDER BY AVG(quantity); 

-- 13. Total sales amount by location with average price above 10   

SELECT location,SUM(price) AS 'TOTAL SALES',AVG(price) AS 'AVERAGE SALES'
FROM pizza_sales
GROUP BY location
ORDER BY location;
-- 14. Total sales amount by day of the week 

SELECT dayname(sale_date),SUM(price)
FROM pizza_sales
GROUP BY dayname(sale_date)
ORDER BY SUM(price);

-- 15. Total sales amount by month and location   

SELECT location,monthname(sale_date),SUM(price)
FROM pizza_sales
GROUP BY location,monthname(sale_date)
ORDER BY SUM(price) DESC;
-- 16. Total sales amount by pizza type with price range categorization ( Price < 10, “Low”, Between  10 and 15, “Medium”, Else “High”)  

ALTER TABLE pizza_sales ADD COLUMN status_sales VARCHAR(100);

SELECT price,
CASE
    WHEN price BETWEEN 0 AND 10 THEN 'LOW'
    WHEN price BETWEEN 10 AND 15 THEN 'MEDIUM'
ELSE
    'HIGH'
END AS price
FROM pizza_sales;

UPDATE pizza_sales
SET status_sales=(CASE
    WHEN price BETWEEN 0 AND 10 THEN 'LOW'
    WHEN price BETWEEN 10 AND 15 THEN 'MEDIUM'
ELSE
    'HIGH'
END );


-- 17. Total sales amount by location with a minimum total sales of 100   
-- 18. Average sales amount per order by pizza type   
-- 19. Total sales amount by location and day of the week  

