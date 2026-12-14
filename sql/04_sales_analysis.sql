-- Positive-sales revenue is not net revenue after returns.

-- Total positive-sales revenue:
SELECT ROUND(SUM(quantity * price), 2) AS total_revenue
FROM online_retail_clean
WHERE invoice NOT LIKE 'C%' AND quantity > 0 AND price > 0;

-- Revenue by country:
SELECT country, ROUND(SUM(quantity * price), 2) AS total_revenue
FROM online_retail_clean
WHERE invoice NOT LIKE 'C%' AND quantity > 0 AND price > 0
GROUP BY country
ORDER BY total_revenue DESC;

-- Monthly revenue and order count:
SELECT DATE_TRUNC('month', invoice_date) AS sales_month,
       ROUND(SUM(quantity * price), 2) AS monthly_revenue,
       COUNT(DISTINCT invoice) AS total_orders
FROM online_retail_clean
WHERE invoice NOT LIKE 'C%' AND quantity > 0 AND price > 0
GROUP BY DATE_TRUNC('month', invoice_date)
ORDER BY sales_month;

-- Month-over-month growth using LAG():
WITH monthly_sales AS (
    SELECT DATE_TRUNC('month', invoice_date) AS sales_month,
           SUM(quantity * price) AS monthly_revenue
    FROM online_retail_clean
    WHERE invoice NOT LIKE 'C%' AND quantity > 0 AND price > 0
    GROUP BY DATE_TRUNC('month', invoice_date)
),
sales_comparison AS (
    SELECT sales_month, monthly_revenue,
           LAG(monthly_revenue) OVER (ORDER BY sales_month) AS previous_month_revenue
    FROM monthly_sales
)
SELECT TO_CHAR(sales_month, 'YYYY-MM') AS month,
       ROUND(monthly_revenue, 2) AS revenue,
       ROUND(previous_month_revenue, 2) AS previous_revenue,
       ROUND(100.0 * (monthly_revenue - previous_month_revenue)
             / NULLIF(previous_month_revenue, 0), 2) AS growth_percentage
FROM sales_comparison
ORDER BY sales_month;
