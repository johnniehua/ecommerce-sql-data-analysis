-- Exclude identified non-standard codes from regular product ranking only.
-- Source rows are not deleted: DOT, POST, M, m, AMAZONFEE, B, S.

-- Inspect alphabetic / non-standard stock codes:
SELECT stock_code, description, COUNT(*) AS number_of_rows,
       SUM(quantity) AS total_quantity,
       ROUND(SUM(quantity * price), 2) AS total_revenue
FROM online_retail_clean
WHERE invoice NOT LIKE 'C%' AND quantity > 0 AND price > 0
  AND (stock_code IN ('DOT', 'POST', 'M', 'm')
       OR stock_code ~ '^[A-Za-z]+$')
GROUP BY stock_code, description
ORDER BY total_revenue DESC;

-- Top 10 regular products with average selling price:
SELECT stock_code, description,
       SUM(quantity) AS units_sold,
       ROUND(SUM(quantity * price), 2) AS total_revenue,
       ROUND(SUM(quantity * price) / NULLIF(SUM(quantity), 0), 2)
           AS average_selling_price
FROM online_retail_clean
WHERE invoice NOT LIKE 'C%' AND quantity > 0 AND price > 0
  AND stock_code NOT IN ('DOT', 'POST', 'M', 'm', 'AMAZONFEE', 'B', 'S')
GROUP BY stock_code, description
ORDER BY total_revenue DESC
LIMIT 10;
