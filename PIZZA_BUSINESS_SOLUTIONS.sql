/*=========================================================
              SALES PERFORMANCE ANALYSIS
=========================================================*/


-- 1. What is the total number of orders placed?

SELECT COUNT(*) AS total_orders
FROM orders;

-- 2. What is the total revenue generated from pizza sales?

SELECT ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM order_details od
JOIN pizzas p
ON od.pizza_id = p.pizza_id;

-- 3. What is the average revenue generated per order?

SELECT ROUND(AVG(order_revenue), 2) AS avg_order_revenue
FROM
(
    SELECT
        od.order_id,
        SUM(od.quantity * p.price) AS order_revenue
    FROM order_details od
    JOIN pizzas p
    ON od.pizza_id = p.pizza_id
    GROUP BY od.order_id
) AS order_summary;

-- 4. Which day generated the highest revenue?

SELECT
    o.order_date,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM orders o
JOIN order_details od
ON o.order_id = od.order_id
JOIN pizzas p
ON od.pizza_id = p.pizza_id
GROUP BY o.order_date
ORDER BY revenue DESC
LIMIT 1;

-- 5. Which month generated the highest revenue?

SELECT
    MONTHNAME(o.order_date) AS month,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM orders o
JOIN order_details od
ON o.order_id = od.order_id
JOIN pizzas p
ON od.pizza_id = p.pizza_id
GROUP BY MONTH(o.order_date), MONTHNAME(o.order_date)
ORDER BY revenue DESC
LIMIT 1;

-- 6. Which month received the highest number of orders?

SELECT
    MONTHNAME(order_date) AS month,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY total_orders DESC
LIMIT 1;

-- 7. Which day of the week receives the maximum number of orders?

SELECT
    DAYNAME(order_date) AS day,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY DAYNAME(order_date)
ORDER BY total_orders DESC
LIMIT 1;

-- 8. Which hour of the day generates the highest revenue?

SELECT
    HOUR(o.order_time) AS hour,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM orders o
JOIN order_details od
ON o.order_id = od.order_id
JOIN pizzas p
ON od.pizza_id = p.pizza_id
GROUP BY HOUR(o.order_time)
ORDER BY revenue DESC
LIMIT 1;


/*=========================================================
            PRODUCT PERFORMANCE ANALYSIS
=========================================================*/

-- Q1. Which pizza generated the highest revenue?

SELECT
    pt.name AS pizza_name,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM order_details od
JOIN pizzas p
ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY revenue DESC
LIMIT 1;


-- Q2. Which pizza generated the least revenue?

SELECT
    pt.name AS pizza_name,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM order_details od
JOIN pizzas p
ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY revenue ASC
LIMIT 1;


-- Q3. Which pizza was ordered the most?

SELECT
    pt.name AS pizza_name,
    SUM(od.quantity) AS total_quantity
FROM order_details od
JOIN pizzas p
ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_quantity DESC
LIMIT 1;


-- Q4. Which pizza was ordered the least?

SELECT
    pt.name AS pizza_name,
    SUM(od.quantity) AS total_quantity
FROM order_details od
JOIN pizzas p
ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_quantity ASC
LIMIT 1;


-- Q5. Which pizza category generates the highest revenue?

SELECT
    pt.category,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM order_details od
JOIN pizzas p
ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY revenue DESC;


-- Q6. Which pizza category sells the highest quantity?

SELECT
    pt.category,
    SUM(od.quantity) AS total_quantity
FROM order_details od
JOIN pizzas p
ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY total_quantity DESC;


-- Q7. Which pizza size contributes the highest revenue?

SELECT
    p.size,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM order_details od
JOIN pizzas p
ON od.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY revenue DESC;


-- Q8. Which pizza size is preferred the most by customers?

SELECT
    p.size,
    SUM(od.quantity) AS total_quantity
FROM order_details od
JOIN pizzas p
ON od.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY total_quantity DESC;


-- Q9. Which pizza size is least preferred by customers?

SELECT
    p.size,
    SUM(od.quantity) AS total_quantity
FROM order_details od
JOIN pizzas p
ON od.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY total_quantity ASC;


-- Q10. What is the average selling price of pizzas in each category?

SELECT
    pt.category,
    ROUND(AVG(p.price), 2) AS avg_price
FROM pizzas p
JOIN pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY avg_price DESC;


-- Q11. How many pizza varieties are available in each category?

SELECT
    category,
    COUNT(*) AS total_varieties
FROM pizza_types
GROUP BY category
ORDER BY total_varieties DESC;




/*=========================================================
                REVENUE ANALYSIS
=========================================================*/

-- Q1. What is the total revenue generated from pizza sales?

SELECT
ROUND(SUM(od.quantity*p.price),2) AS total_revenue
FROM order_details od
JOIN pizzas p
ON od.pizza_id=p.pizza_id;


-- Q2. What is the average revenue generated per order?

SELECT
ROUND(AVG(order_revenue),2) AS avg_order_revenue
FROM
(
SELECT
od.order_id,
SUM(od.quantity*p.price) AS order_revenue
FROM order_details od
JOIN pizzas p
ON od.pizza_id=p.pizza_id
GROUP BY od.order_id
)t;


-- Q3. Which pizza contributes the highest percentage of total revenue?

SELECT
pt.name,
ROUND(SUM(od.quantity*p.price),2) Revenue,
ROUND(
SUM(od.quantity*p.price)/
(
SELECT SUM(od2.quantity*p2.price)
FROM order_details od2
JOIN pizzas p2
ON od2.pizza_id=p2.pizza_id
)*100,2
) Revenue_Percentage
FROM pizza_types pt
JOIN pizzas p
ON pt.pizza_type_id=p.pizza_type_id
JOIN order_details od
ON p.pizza_id=od.pizza_id
GROUP BY pt.name
ORDER BY Revenue_Percentage DESC;


-- Q4. Which pizza category contributes the highest revenue?

SELECT
pt.category,
ROUND(SUM(od.quantity*p.price),2) Revenue
FROM pizza_types pt
JOIN pizzas p
ON pt.pizza_type_id=p.pizza_type_id
JOIN order_details od
ON p.pizza_id=od.pizza_id
GROUP BY pt.category
ORDER BY Revenue DESC;


-- Q5. Which pizza size contributes the highest revenue?

SELECT
p.size,
ROUND(SUM(od.quantity*p.price),2) Revenue
FROM pizzas p
JOIN order_details od
ON p.pizza_id=od.pizza_id
GROUP BY p.size
ORDER BY Revenue DESC;


-- Q6. Which are the Top 5 revenue-generating pizzas?

SELECT
pt.name,
ROUND(SUM(od.quantity*p.price),2) Revenue
FROM pizza_types pt
JOIN pizzas p
ON pt.pizza_type_id=p.pizza_type_id
JOIN order_details od
ON p.pizza_id=od.pizza_id
GROUP BY pt.name
ORDER BY Revenue DESC
LIMIT 5;


-- Q7. Which are the Bottom 5 revenue-generating pizzas?

SELECT
pt.name,
ROUND(SUM(od.quantity*p.price),2) Revenue
FROM pizza_types pt
JOIN pizzas p
ON pt.pizza_type_id=p.pizza_type_id
JOIN order_details od
ON p.pizza_id=od.pizza_id
GROUP BY pt.name
ORDER BY Revenue
LIMIT 5;


/*=========================================================
             ORDER & TIME ANALYSIS
=========================================================*/

-- Q1. What is the total number of orders placed?

SELECT COUNT(*) Total_Orders
FROM orders;


-- Q2. Which hour receives the highest number of orders?

SELECT
HOUR(order_time) Hour,
COUNT(*) Orders
FROM orders
GROUP BY Hour
ORDER BY Orders DESC;


-- Q3. Which hour generates the highest revenue?

SELECT
HOUR(o.order_time) Hour,
ROUND(SUM(quantity*price),2) Revenue
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
JOIN pizzas p
ON od.pizza_id=p.pizza_id
GROUP BY Hour
ORDER BY Revenue DESC;


-- Q4. Which day receives the highest number of orders?

SELECT
DAYNAME(order_date) Day,
COUNT(*) Orders
FROM orders
GROUP BY Day
ORDER BY Orders DESC;


-- Q5. Which day generates the highest revenue?

SELECT
order_date,
ROUND(SUM(quantity*price),2) Revenue
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
JOIN pizzas p
ON od.pizza_id=p.pizza_id
GROUP BY order_date
ORDER BY Revenue DESC
LIMIT 1;


-- Q6. Which month generates the highest revenue?

SELECT
MONTHNAME(order_date) Month,
ROUND(SUM(quantity*price),2) Revenue
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
JOIN pizzas p
ON od.pizza_id=p.pizza_id
GROUP BY MONTH(order_date),MONTHNAME(order_date)
ORDER BY Revenue DESC;


-- Q7. Which month receives the highest number of orders?

SELECT
MONTHNAME(order_date) Month,
COUNT(*) Orders
FROM orders
GROUP BY MONTH(order_date),MONTHNAME(order_date)
ORDER BY Orders DESC;


-- Q8. What is the average number of pizzas sold per day?

SELECT
ROUND(AVG(total_pizzas),2) Avg_Pizzas
FROM
(
SELECT
order_date,
SUM(quantity) total_pizzas
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
GROUP BY order_date
)t;



/*=========================================================
            ADVANCED BUSINESS INSIGHTS
=========================================================*/

-- Q1. How has cumulative revenue grown over time?

WITH daily_sales AS
(
SELECT
order_date,
SUM(quantity*price) Revenue
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
JOIN pizzas p
ON od.pizza_id=p.pizza_id
GROUP BY order_date
)

SELECT
order_date,
Revenue,
SUM(Revenue) OVER(ORDER BY order_date) Cumulative_Revenue
FROM daily_sales;


-- Q2. Which are the Top 3 revenue-generating pizzas within each category?

WITH cte AS
(
SELECT
pt.category,
pt.name,
SUM(quantity*price) Revenue,
DENSE_RANK() OVER(
PARTITION BY pt.category
ORDER BY SUM(quantity*price) DESC
) Ranking
FROM pizza_types pt
JOIN pizzas p
ON pt.pizza_type_id=p.pizza_type_id
JOIN order_details od
ON p.pizza_id=od.pizza_id
GROUP BY pt.category,pt.name
)

SELECT *
FROM cte
WHERE Ranking<=3;


-- Q3. Which pizzas perform above the average revenue?

WITH revenue_cte AS
(
SELECT
pt.name,
SUM(quantity*price) Revenue
FROM pizza_types pt
JOIN pizzas p
ON pt.pizza_type_id=p.pizza_type_id
JOIN order_details od
ON p.pizza_id=od.pizza_id
GROUP BY pt.name
)

SELECT *
FROM revenue_cte
WHERE Revenue>
(
SELECT AVG(Revenue)
FROM revenue_cte
);


-- Q4. Rank all pizzas based on revenue.

SELECT
pt.name,
SUM(quantity*price) Revenue,
RANK() OVER(
ORDER BY SUM(quantity*price) DESC
) Ranking
FROM pizza_types pt
JOIN pizzas p
ON pt.pizza_type_id=p.pizza_type_id
JOIN order_details od
ON p.pizza_id=od.pizza_id
GROUP BY pt.name;


-- Q5. Compare each day's revenue with the previous day.

WITH sales AS
(
SELECT
order_date,
SUM(quantity*price) Revenue
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
JOIN pizzas p
ON od.pizza_id=p.pizza_id
GROUP BY order_date
)

SELECT
order_date,
Revenue,
LAG(Revenue) OVER(ORDER BY order_date) Previous_Day_Revenue
FROM sales;

