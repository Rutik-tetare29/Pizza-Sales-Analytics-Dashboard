USE pizza_data;

CREATE TABLE pizza_sales (
    pizza_id INT,
    order_id INT,
    pizza_name_id VARCHAR(50),
    quantity INT,
    order_date DATE,
    order_time TIME,
    unit_price DECIMAL(10,2),
    total_price DECIMAL(10,2),
    pizza_size VARCHAR(10),
    pizza_category VARCHAR(50),
    pizza_ingredients VARCHAR(500),
    pizza_name VARCHAR(150)
);

ALTER TABLE pizza_sales
ADD COLUMN order_date_temp DATE;

SET SQL_SAFE_UPDATES = 0;

UPDATE pizza_sales
SET order_date_temp = STR_TO_DATE(order_date, '%d-%m-%Y');

SET SQL_SAFE_UPDATES = 1;

SELECT pizza_id, order_date, order_date_temp
FROM pizza_sales
LIMIT 10;

ALTER TABLE pizza_sales
DROP COLUMN order_date;

ALTER TABLE pizza_sales
CHANGE COLUMN order_date_temp order_date DATE;

SELECT order_date FROM pizza_sales;
SELECT COUNT(*) FROM pizza_sales;

ALTER TABLE pizza_sales
MODIFY COLUMN order_date DATE AFTER quantity;

# KPI’s
# 1.Total Revenue
SELECT SUM(total_price) AS Total_Revenue FROM pizza_sales;

# 2.Average Order Value
SELECT SUM(total_price) / COUNT(DISTINCT order_id) as Avg_Order_Value FROM pizza_sales;

# 3.Total Pizzas Sold
SELECT SUM(quantity) AS total_pizza FROM pizza_sales;

# 4.Total Orders
SELECT COUNT(DISTINCT order_id) AS total_orders FROM pizza_sales;

# 5. Average Pizza per Order
SELECT SUM(quantity) / COUNT(DISTINCT order_id) AS avg_pizza_per_order FROM pizza_sales;

# 
# Daily Trend for Total Orders
SELECT DAYNAME(order_date) AS order_day, COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY DAYNAME(order_date);

# Monthly Trend for Total Orders
SELECT MONTHNAME(order_date) AS Month_name, COUNT(DISTINCT order_id) AS Total_orders
FROM pizza_sales
GROUP BY MONTHNAME(order_date) 
ORDER BY Total_orders DESC;

# % of Sales by pizza category
SELECT 
    pizza_category,
    ROUND(SUM(total_price), 2) AS total_sales,
    ROUND(SUM(total_price) * 100 / (SELECT SUM(total_price) FROM pizza_sales), 2) AS percentage_of_total_sales
FROM 
    pizza_sales
GROUP BY 
    pizza_category
ORDER BY 
    percentage_of_total_sales DESC;    

# % of sales by pizza size
SELECT 
	pizza_size, 
	ROUND(SUM(total_price), 2) AS total_sales,
	ROUND(SUM(total_price) * 100 / (SELECT SUM(total_price) FROM pizza_sales), 2) AS percentage_of_total_sales_p_size
FROM pizza_sales
GROUP BY pizza_size
ORDER BY pizza_size;

# Total Pizzas Sold by Pizza Category
SELECT 
    pizza_category,
    SUM(quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_category
ORDER BY total_pizzas_sold DESC;

# Top 5 pizza by Revenue
SELECT pizza_name, ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue DESC
LIMIT 5;

# Bottom 5 pizzas by Revenue
SELECT pizza_name, ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue ASC
LIMIT 5;

#Top 5 Pizzas by Quantity Sold
SELECT
    pizza_name,
    SUM(quantity) AS total_quantity
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_quantity DESC
LIMIT 5;

# Top 5 pizza by total Orders
SELECT pizza_name, COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_orders DESC
LIMIT 5; 

# Bottom 5 Pizzas by Quantity Sold
SELECT
    pizza_name,
    SUM(quantity) AS total_quantity
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_quantity ASC
LIMIT 5;

# Bottom 5 pizza by total Orders
SELECT pizza_name, COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_orders ASC
LIMIT 5;
-- We can add the Category also WHERE pizza_category = 'Classic'


