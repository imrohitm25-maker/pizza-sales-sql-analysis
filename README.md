# pizza-sales-sql-analysis
"An end-to-end SQL analysis of pizza restaurant sales data, exploring revenue trends, order patterns, and product performance across time, category, and size. Built in MySQL using joins, subqueries, CTEs, and window functions (RANK, DENSE_RANK, LAG) to answer real-world business questions."


# 🍕 Pizza Sales Analysis (SQL)

An end-to-end SQL project analyzing sales data for a fictional pizza restaurant ("Pizza Hut" schema). The project uses MySQL to explore order patterns, revenue drivers, product performance, and time-based trends, then applies window functions and CTEs for deeper business insights.

## 📂 Project Files

| File | Description |
|---|---|
| `https://github.com/imrohitm25-maker/pizza-sales-sql-analysis/blob/main/PIZZA_DATA.sql` | Database schema creation and data population (orders, order_details, pizzas, pizza_types) |
| `https://github.com/imrohitm25-maker/pizza-sales-sql-analysis/blob/main/PIZZA_BUSINESS_SOLUTIONS.sql` | All analytical queries, organized by business question category |

## 🗄️ Database Schema

The database (`pizzahut`) consists of four related tables:

- **orders** — `order_id`, `order_date`, `order_time`
- **order_details** — `order_details_id`, `order_id`, `pizza_id`, `quantity`
- **pizzas** — `pizza_id`, `pizza_type_id`, `size`, `price`
- **pizza_types** — `pizza_type_id`, `name`, `category`, `ingredients`

**Relationships:**
`orders` → `order_details` (1:N via `order_id`)
`order_details` → `pizzas` (N:1 via `pizza_id`)
`pizzas` → `pizza_types` (N:1 via `pizza_type_id`)

## 🎯 Objectives

This project answers key business questions across four areas:

### 1. Sales Performance Analysis
- Total orders and total/average revenue
- Highest revenue day, month, and hour
- Order volume trends by day of week and month

### 2. Product Performance Analysis
- Best- and worst-selling pizzas (by revenue and quantity)
- Revenue and quantity breakdown by category and size
- Average price and variety count per category

### 3. Revenue Analysis
- Revenue contribution percentage by pizza
- Top/bottom category, size, and pizza rankings
- Top 5 and Bottom 5 revenue-generating pizzas

### 4. Order & Time Analysis
- Peak ordering hours and days
- Highest-revenue day/month/hour
- Average pizzas sold per day

### 5. Advanced Business Insights
- Cumulative revenue growth over time (window functions)
- Top 3 pizzas per category (`DENSE_RANK`)
- Pizzas performing above average revenue
- Full pizza revenue ranking (`RANK`)
- Day-over-day revenue comparison (`LAG`)

## 🛠️ Tools & Techniques

- **SQL Dialect:** MySQL
- **Techniques used:**
  - Joins (`INNER JOIN`) across 4 tables
  - Aggregate functions (`SUM`, `AVG`, `COUNT`)
  - Subqueries and derived tables
  - Common Table Expressions (`WITH`)
  - Window functions: `SUM() OVER()`, `RANK()`, `DENSE_RANK()`, `LAG()`
  - Date/time functions: `MONTHNAME()`, `DAYNAME()`, `HOUR()`, `MONTH()`

## 🚀 How to Run

1. Open your MySQL client (e.g., MySQL Workbench, DBeaver, or CLI).
2. Run `PIZZA_DATA.sql` to create the database, tables, and load the data.
   ```sql
   SOURCE : https://github.com/imrohitm25-maker/pizza-sales-sql-analysis/blob/main/PIZZA_DATA.sql;
   ```
3. Run the queries in `PIZZA_BUSINESS_SOLUTIONS.sql` to reproduce the analysis.
   ```sql
   USE pizzahut;
   SOURCE : https://github.com/imrohitm25-maker/pizza-sales-sql-analysis/blob/main/PIZZA_BUSINESS_SOLUTIONS.sql;
   ```

## 📊 Sample Insights

> Replace these placeholders with your actual results after running the queries.

## 📌 Key Performance Indicators (KPIs)

- **Total Orders:** 21,350
- **Total Revenue:** $817,860.05
- **Best-Selling Pizza (by Revenue):** The Thai Chicken Pizza
- **Most Ordered Pizza (by Quantity):** The Classic Deluxe Pizza
- **Top Category:** Classic
- **Peak Ordering Hour:** 12:00 PM
- **Busiest Day of the Week:** Friday

## 📌 Possible Extensions

- Connect this dataset to Power BI / Tableau for an interactive dashboard
- Add customer-level analysis if customer data becomes available
- Forecast future sales using the cumulative revenue trend

## 📄 License

This project is open for educational and portfolio use.
