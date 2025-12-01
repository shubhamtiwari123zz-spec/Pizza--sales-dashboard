create database pizza;
USE pizza;
SELECT * FROM pizza_sales;
SELECT COUNT(*) FROM pizza_sales;
select sum(total_price) as total_revenue from pizza_sales;
select sum(total_price)  / count(distinct order_id) as avg_order_value from pizza_sales;
select count(distinct order_id) as total_orders from pizza_sales;
select sum(quantity) / count(distinct order_id) from pizza_sales;
ALTER TABLE pizza_sales 
MODIFY COLUMN order_date date;

describe pizza_sales;
ALTER TABLE pizza_sales 
ADD COLUMN order_date_new DATE;

UPDATE pizza_sales
SET order_date_new = STR_TO_DATE(order_date, '%d-%m-%Y');

SELECT DAYNAME(order_date) AS order_day,COUNT(DISTINCT order_id) AS total_orders FROM pizza_sales
GROUP BY DAYNAME(order_date);

SELECT monthNAME( order_date) AS month_name ,COUNT(DISTINCT order_id) AS total_orders FROM pizza_sales
GROUP BY monthNAME( order_date) 
order by total_orders desc;

SELECT pizza_category,ROUND(SUM(total_price), 2) AS total_sales, ROUND( SUM(total_price) * 100 / (SELECT SUM(total_price) FROM pizza_sales WHERE MONTH(order_date) = 1),
    2) AS pct_of_sales
FROM pizza_sales
WHERE MONTH(order_date) = 1
GROUP BY pizza_category
ORDER BY total_sales DESC;

SELECT 
    pizza_size,
    ROUND(SUM(total_price), 2) AS total_sales,
    ROUND(SUM(total_price) * 100 / (SELECT SUM(total_price) FROM pizza_sales), 2) AS pct_of_sales
FROM pizza_sales
GROUP BY pizza_size
ORDER BY total_sales DESC;

SELECT 
    pizza_size,
    ROUND(SUM(total_price), 2) AS total_sales,
    ROUND(
        SUM(total_price) * 100 /
        (SELECT SUM(total_price) 
         FROM pizza_sales 
         WHERE QUARTER(order_date) = 1),
    2) AS pct_of_sales
FROM pizza_sales
WHERE QUARTER(order_date) = 1
GROUP BY pizza_size
ORDER BY total_sales DESC;

select pizza_name , sum(total_price) as total_revenue from pizza_sales
group by pizza_name
order by total_revenue asc limit 5;

-- top 5 by quantity 
select pizza_name , sum(quantity) as total_quantity from pizza_sales
group by pizza_name
order by total_quantity desc limit 5;

-- bottom 5 by quantity
select pizza_name , sum(quantity) as total_quantity from pizza_sales
group by pizza_name
order by total_quantity asc limit 5;

-- top 5 by orders
select pizza_name , count(distinct order_id) as total_orders from pizza_sales
group by pizza_name
order by total_orders desc limit 5;

-- bottom 5 by orders 
select pizza_name , count(distinct order_id) as total_orders from pizza_sales
group by pizza_name
order by total_orders asc limit 5;




