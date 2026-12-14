-- Preserve staging_online_retail. Do not drop or overwrite raw data.
-- Expected corrected staging columns:
-- invoice, stock_code_new, description, quantity, invoice_date_new,
-- price, customer_id_correct, country
--
-- The table was created during the original project. Kept commented to
-- prevent accidental recreation of an existing table:
--
-- CREATE TABLE online_retail_clean AS
-- SELECT TRIM(invoice) AS invoice,
--        TRIM(stock_code_new) AS stock_code,
--        TRIM(description) AS description,
--        NULLIF(TRIM(quantity), '')::INTEGER AS quantity,
--        TO_TIMESTAMP(invoice_date_new, 'DD.MM.YYYY HH24:MI') AS invoice_date,
--        REPLACE(TRIM(price), ',', '.')::NUMERIC(12,2) AS price,
--        customer_id_correct AS customer_id,
--        TRIM(country) AS country
-- FROM staging_online_retail;

-- Row-count comparison:
SELECT 'staging_online_retail' AS table_name, COUNT(*) AS row_count
FROM staging_online_retail
UNION ALL
SELECT 'online_retail_clean', COUNT(*) FROM online_retail_clean;

-- Missing-value checks:
SELECT
 COUNT(*) FILTER (WHERE invoice IS NULL OR TRIM(invoice) = '') AS missing_invoice,
 COUNT(*) FILTER (WHERE stock_code IS NULL OR TRIM(stock_code) = '') AS missing_stock_code,
 COUNT(*) FILTER (WHERE description IS NULL OR TRIM(description) = '') AS missing_description,
 COUNT(*) FILTER (WHERE quantity IS NULL) AS missing_quantity,
 COUNT(*) FILTER (WHERE invoice_date IS NULL) AS missing_invoice_date,
 COUNT(*) FILTER (WHERE price IS NULL) AS missing_price,
 COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_id,
 COUNT(*) FILTER (WHERE country IS NULL OR TRIM(country) = '') AS missing_country
FROM online_retail_clean;

-- Cancellation rows:
SELECT COUNT(*) AS cancellation_rows
FROM online_retail_clean WHERE invoice LIKE 'C%';

-- Duplicate-looking invoice/product combinations: inspect; do not auto-delete.
SELECT invoice, stock_code, description, COUNT(*) AS row_count
FROM online_retail_clean
GROUP BY invoice, stock_code, description
HAVING COUNT(*) > 1
ORDER BY row_count DESC
LIMIT 50;

-- Inspect unusually large positive-sales lines:
SELECT customer_id, invoice, invoice_date, stock_code, description,
       quantity, price, quantity * price AS line_revenue
FROM online_retail_clean
WHERE invoice NOT LIKE 'C%' AND quantity > 0 AND price > 0
  AND quantity >= 10000
ORDER BY quantity DESC;
