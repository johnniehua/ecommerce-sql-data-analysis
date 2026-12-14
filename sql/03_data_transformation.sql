-- Keep the cleaned transaction-level table for this analysis.
-- Optional reusable view of positive-sales rows:
CREATE OR REPLACE VIEW vw_positive_sales AS
SELECT invoice, stock_code, description, quantity, invoice_date,
       price, customer_id, country, quantity * price AS line_revenue
FROM online_retail_clean
WHERE invoice NOT LIKE 'C%' AND quantity > 0 AND price > 0;

-- Validate the view:
SELECT COUNT(*) AS positive_sales_rows,
       ROUND(SUM(line_revenue), 2) AS positive_sales_revenue
FROM vw_positive_sales;
