-- Q1: What is the overall business performance?

SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers
FROM superstore;

-- Q2: Which product categories generate the highest sales and profit?

SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY category
ORDER BY total_sales DESC;

-- Q3: Which sub-categories are the most profitable?

SELECT
    sub_category,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY sub_category
ORDER BY total_profit DESC;

-- Q4: Which sub-categories are causing losses?

SELECT
    sub_category,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY sub_category
HAVING total_profit < 0
ORDER BY total_profit;

-- Q5: Which regions contribute the most to revenue and profit?

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;

-- Q6: Who are the top customers driving revenue?

SELECT
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- Q7: How do different customer segments perform?

SELECT
    segment,
    COUNT(DISTINCT customer_id) AS customers,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY segment;

-- Q8: Which customers are repeat buyers?

SELECT
    customer_name,
    COUNT(DISTINCT order_id) AS orders
FROM superstore
GROUP BY customer_name
HAVING orders > 5
ORDER BY orders DESC;

-- Q9: How does discount impact profitability?

SELECT
    ROUND(discount, 1) AS discount_rate,
    ROUND(AVG(profit), 2) AS avg_profit
FROM superstore
GROUP BY discount_rate
ORDER BY discount_rate;

-- Q10: Which high-discount orders are causing losses?

SELECT
    product_name,
    discount,
    profit
FROM superstore
WHERE discount >= 0.4 AND profit < 0
LIMIT 20;

-- Q11: What are the monthly sales trends?

SELECT
    order_month,
    ROUND(SUM(sales), 2) AS monthly_sales
FROM superstore
GROUP BY order_month
ORDER BY order_month;

-- Q12: How does shipping performance vary by ship mode?

SELECT
    ship_mode,
    ROUND(AVG(shipping_days), 2) AS avg_shipping_days
FROM superstore
GROUP BY ship_mode;

