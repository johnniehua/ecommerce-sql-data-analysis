-- Customer-level analysis excludes transactions with missing Customer ID.

-- Top 10 customers:
SELECT customer_id,
       COUNT(DISTINCT invoice) AS total_orders,
       SUM(quantity) AS total_items,
       ROUND(SUM(quantity * price), 2) AS total_revenue
FROM online_retail_clean
WHERE customer_id IS NOT NULL
  AND invoice NOT LIKE 'C%' AND quantity > 0 AND price > 0
GROUP BY customer_id
ORDER BY total_revenue DESC
LIMIT 10;

-- Inspect selected high-value / high-quantity customers:
SELECT customer_id, invoice, invoice_date, stock_code, description,
       quantity, price, quantity * price AS line_revenue
FROM online_retail_clean
WHERE customer_id IN (12346, 16446) AND invoice NOT LIKE 'C%'
ORDER BY customer_id, invoice_date;
