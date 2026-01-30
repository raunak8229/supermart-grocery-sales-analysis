--Create a database name->supermartgrocery
--Lets create a table
DROP TABLE IF EXISTS supermart_sales;
CREATE TABLE supermart_sales(
	order_id VARCHAR(15),
	customer_name VARCHAR(20),
	category VARCHAR(50),
	sub_category VARCHAR(50),
	city VARCHAR(30),
	order_date DATE,
	region VARCHAR(10),
	sales FLOAT,
	salesfault VARCHAR(10),
	discount FLOAT,
	profit FLOAT,
	state VARCHAR(20),
	year INT,
	month_name VARCHAR(20),
	order_month VARCHAR(3),
	month_no INT,
	profit_margin FLOAT
);
--Preview the data
SELECT * FROM supermart_sales LIMIT 5;

--Calculate Total sales & total profit
SELECT
	ROUND(SUM(sales):: numeric, 2) AS total_sales,
	ROUND(SUM(profit):: numeric, 2) AS total_profit
FROM supermart_sales;

--Sales by Category
SELECT 
	category,
	ROUND(SUM(sales):: numeric, 2) AS total_sales
FROM supermart_sales
GROUP BY category
ORDER BY total_sales DESC;

--Top 5 sub-category by sales
SELECT
	sub_category,
	ROUND(SUM(sales):: numeric, 2) AS total_sales
FROM supermart_sales
GROUP BY sub_category
ORDER BY total_sales DESC
LIMIT 10;

--Monthly sales trend
SELECT 
	year,
	month_name,
	ROUND(SUM(sales):: numeric, 2) AS monthly_sales
FROM supermart_sales
GROUP BY year, month_no, month_name
ORDER BY year, month_no;

--Yearly sales trends or growth
SELECT
	year,
	ROUND(SUM(sales):: numeric, 2) AS yearly_sales
FROM supermart_sales
GROUP BY year
ORDER BY year DESC;

--Profit by Category
SELECT
	category,
	ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM supermart_sales
GROUP BY category
ORDER BY total_profit DESC;

--Loss making sub_category
SELECT 
	sub_category,
	ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM supermart_sales
GROUP BY sub_category
HAVING SUM(profit)< 0
ORDER BY total_profit;

--High Sales but Low Profit sub-category
SELECT 
	sub_category,
	ROUND(SUM(sales):: numeric, 2) AS total_sales,
	ROUND(SUM(profit)::numeric, 2) AS total_profit,
	ROUND((SUM(sales)::numeric) - (SUM(profit)::numeric)::numeric, 2) AS diff
FROM supermart_sales
GROUP BY sub_category
ORDER BY diff DESC;

--Avergae profit by discount level
SELECT
	discount,
	ROUND(AVG(profit):: numeric, 2) AS avg_profit
FROM supermart_sales
GROUP BY discount
ORDER BY discount ;

--Does Higher Discount Reduce profit
SELECT 
	discount,
	ROUND(SUM(sales):: numeric, 2) AS total_sales,
	ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM supermart_sales
GROUP BY discount
ORDER BY discount DESC;

--Top 5 customers by sales
SELECT 
	customer_name,
	SUM(sales) AS total_sales
FROM supermart_sales
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 5;

-- Repeat Customers
SELECT
	customer_name,
	COUNT(order_id) AS orders
FROM supermart_sales
GROUP BY customer_name
ORDER BY orders DESC
LIMIT 5;

--Rank Categories by Profit
SELECT 
	category,
	ROUND(SUM(profit):: numeric, 2) AS total_profit,
	RANK() OVER (ORDER BY ROUND(SUM(profit):: numeric, 2) DESC) AS profit_rank
FROM supermart_sales
GROUP BY category;
SELECT * FROM supermart_sales LIMIT 5;

--Running Total of Sales
SELECT 
	order_date,
	SUM(sales) OVER (ORDER BY order_date) AS running_sales
FROM supermart_sales;

