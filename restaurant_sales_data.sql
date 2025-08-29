DROP TABLE IF EXISTS sales_data

CREATE TABLE sales_data(
id SERIAL PRIMARY KEY,
Order_id INT,
Order_date DATE,
Product VARCHAR(100) NOT NULL,
Price_usd NUMERIC(10,2),
Quantity NUMERIC(10,2),
Purchase_type VARCHAR(50),
Payment_method VARCHAR(50),
Manager VARCHAR(50),
City VARCHAR(10)
);

SELECT * FROM sales_data

--Finding null values

SELECT * FROM sales_data
WHERE order_id is NULL
OR
order_date is NULL
OR
product is NULL
OR
price_usd is NULL
OR
quantity is null
or
purchase_type is null
or
payment_method is null
or
manager is null
or 
city is null

--Q.1) Most Preferred Payment Method ?

SELECT DISTINCT payment_method, COUNT(*) AS total_transactions
FROM sales_data
GROUP BY payment_method
ORDER BY total_transactions desc
LIMIT 1;

--Q.2) Most Selling Products - By Quantity & By Revenue ?
SELECT product,
SUM(price_usd * quantity) AS Total_revenue,
SUM(quantity) AS Total_quantity
FROM sales_data
GROUP BY product
ORDER BY Total_revenue DESC;

--Q.3) Which city had maximum revenue , or , Which Manager earned maximum revenue ?

SELECT manager, city,
SUM(price_usd * quantity) AS Total_revenue
FROM sales_data
GROUP BY manager, city
ORDER BY Total_revenue DESC
LIMIT 1;

--Q4. Average Order Value by City?

SELECT city, avg(price_usd * quantity) AS Avg_order_value
FROM Sales_data
GROUP BY city
ORDER BY Avg_order_value DESC;

--Q5. Find all orders where the revenue exceeds $500?

SELECT order_id,
    order_date,
    city,
    manager,
    product,
    price_usd,
    quantity,
	(price_usd * quantity) AS Total_revenue
FROM Sales_data
WHERE (price_usd * quantity) > 500
ORDER BY Total_revenue DESC;

--Q.6) Average 'Quantity Sold' & 'Average Revenue' for each product ?

SELECT DISTINCT product,
ROUND(AVG(quantity * price_usd)) AS Avg_revenue,
ROUND(AVG(quantity)) AS Avg_quantity_sold
FROM Sales_data
GROUP BY product;

