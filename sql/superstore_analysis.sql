CREATE TABLE superstore_sales (
    row_id INT PRIMARY KEY,
    order_id VARCHAR(30),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(30),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country_region VARCHAR(100),
    city VARCHAR(100),
    state_prov VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(100),
    product_name VARCHAR(255),
    sales DECIMAL(12,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(12,2)
);
USE sales_analysis;

SELECT COUNT(*) 
FROM superstore_sales;
DESCRIBE superstore_sales;

SELECT row_id, sales, quantity, discount, profit
FROM superstore_sales
LIMIT 10;
SELECT
    COUNT(*) AS total_records,
    MIN(row_id) AS first_row,
    MAX(row_id) AS last_row
FROM superstore_sales;
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT row_id) AS unique_ids,
    COUNT(*) - COUNT(DISTINCT row_id) AS duplicate_ids
FROM superstore_sales;
SELECT
    COUNT(*) AS total_records,
    SUM(order_date IS NULL) AS missing_order_date,
    SUM(sales IS NULL) AS missing_sales,
    SUM(quantity IS NULL) AS missing_quantity,
    SUM(profit IS NULL) AS missing_profit
FROM superstore_sales;
select
    COUNT(*) AS total_records,
    SUM(sales < 0) AS negative_sales,
    SUM(profit < 0) AS negative_profit,
    SUM(sales = 0) AS zero_sales
FROM superstore_sales;
SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY category
ORDER BY total_profit DESC;
SELECT
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY region
ORDER BY total_sales DESC;
SELECT
    customer_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;
SELECT
    customer_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY customer_name
ORDER BY total_profit DESC
LIMIT 10;
SELECT
    customer_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY customer_name
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;
SELECT
    COUNT(DISTINCT customer_name) AS total_customers
FROM superstore_sales;

SELECT
    product_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;
SELECT
    product_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

SELECT
    product_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY sales_month;
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    COUNT(*) AS total_orders,
    AVG(sales) AS average_sales
FROM superstore_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY sales_month;
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    SUM(sales) AS total_sales
FROM superstore_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY total_sales DESC
LIMIT 1;
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    SUM(sales) AS total_sales
FROM superstore_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY total_sales ASC
LIMIT 1;
SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date,
    COUNT(*) AS total_records
FROM superstore_sales;
SELECT
    YEAR(order_date) AS sales_year,
    COUNT(*) AS total_records,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY YEAR(order_date)
ORDER BY sales_year;
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    SUM(sales) AS total_sales
FROM superstore_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY total_sales ASC
LIMIT 1;
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY total_profit DESC
LIMIT 1;
SELECT
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(*) AS total_orders
FROM superstore_sales
GROUP BY region
ORDER BY total_sales DESC;
SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(*) AS total_orders
FROM superstore_sales
GROUP BY category
ORDER BY total_sales DESC;
SELECT
    segment,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(*) AS total_orders
FROM superstore_sales
GROUP BY segment
ORDER BY total_sales DESC;
SELECT
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(*) AS total_orders
FROM superstore_sales
GROUP BY sub_category
ORDER BY total_sales DESC;
SELECT
    ship_mode,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(*) AS total_orders
FROM superstore_sales
GROUP BY ship_mode
ORDER BY total_sales DESC;


