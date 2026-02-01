USE restaurant_service;
SELECT * FROM pizza_sales_excel_file;
select sum(total_price) AS total_revenue FROM pizza_sales_excel_file;
select sum(total_price)/count(distinutorder_id)AS avg_order_value
FROM pizza_sales_excel_file;
select sum(quantity) AS total_pizza_sold FROM pizza_sales_excel_file;
select count(DISTINCT order_id) AS total_orders 
FROM pizza_sales_excel_file;
select round(sum(quantity)/count(DISTINCT order_id),2) AS avg_pizzas_per_order
FROM pizza_sales_excel_file;

# aregate functions
select  MIN(total_price) as total_revenue FROM pizza_sales_excel_file;

select MAX(total_price) as total_revenue FROM pizza_sales_excel_file;

select SUM(total_price) as total_revenue FROM pizza_sales_excel_file;

select COUNT(total_price) as total_revenue FROM pizza_sales_excel_file;

select AVG(total_price) as total_revenue FROM pizza_sales_excel_file;

# charts requrimwnt
# total orders by day of the week
SELECT 
    DAYNAME(order_date) AS order_day,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales_excel_file
WHERE QUARTER(order_date) = 1
GROUP BY DAYNAME(order_date)
ORDER BY FIELD(order_day,
    'Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday');

# total orders by hour of the day
SELECT 
    HOUR(order_time) AS order_hours,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales_excel_file
GROUP BY HOUR(order_time)
ORDER BY HOUR(order_time);

#revenue and percentage by pizza category
select pizza_category,
   cast(sum(total_price)as decimal(10,2))as total_revenue,
cast(sum(total_price)*100.0/
     (select sum(total_price)FROM pizza_sales_excel_file) as decimal(10,2))as pct
     FROM pizza_sales_excel_file
     group by pizza_category;
     # pizza sales sold in ascending order
     SELECT 
    pizza_name, 
    SUM(quantity) AS total_pizza_sold
FROM pizza_sales_excel_file
GROUP BY pizza_name
ORDER BY total_pizza_sold ASC
LIMIT 5;
   
   # pizza sales sold in descending order
   SELECT 
    pizza_name, 
    SUM(quantity) AS total_pizza_sold
FROM pizza_sales_excel_file
GROUP BY pizza_name
ORDER BY total_pizza_sold desc
LIMIT 6;

















