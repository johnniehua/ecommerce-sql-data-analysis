-- RFM analysis. Fixed reference date: 2011-12-10.
-- Recency: days since last positive-sales purchase.
-- Frequency: distinct positive-sales invoices.
-- Monetary: positive-sales revenue.
-- NTILE(5) creates approximate quintiles; ties may cross bucket boundaries.

-- Customer-level RFM metrics:
SELECT customer_id,
       MAX(invoice_date) AS last_purchase_date,
       DATE '2011-12-10' - MAX(invoice_date)::date AS recency_days,
       COUNT(DISTINCT invoice) AS frequency,
       ROUND(SUM(quantity * price), 2) AS monetary
FROM online_retail_clean
WHERE customer_id IS NOT NULL
  AND invoice NOT LIKE 'C%' AND quantity > 0 AND price > 0
GROUP BY customer_id
ORDER BY monetary DESC;

-- RFM scores:
WITH customer_metrics AS (
    SELECT customer_id,
           MAX(invoice_date)::date AS last_purchase_date,
           DATE '2011-12-10' - MAX(invoice_date)::date AS recency_days,
           COUNT(DISTINCT invoice) AS frequency,
           SUM(quantity * price) AS monetary
    FROM online_retail_clean
    WHERE customer_id IS NOT NULL
      AND invoice NOT LIKE 'C%' AND quantity > 0 AND price > 0
    GROUP BY customer_id
),
rfm_scores AS (
    SELECT *,
           NTILE(5) OVER (ORDER BY recency_days DESC) AS recency_score,
           NTILE(5) OVER (ORDER BY frequency ASC) AS frequency_score,
           NTILE(5) OVER (ORDER BY monetary ASC) AS monetary_score
    FROM customer_metrics
)
SELECT customer_id, recency_days, frequency,
       ROUND(monetary, 2) AS monetary,
       recency_score, frequency_score, monetary_score,
       CONCAT(recency_score, frequency_score, monetary_score) AS rfm_score
FROM rfm_scores
ORDER BY monetary DESC;

-- RFM segment summary:
WITH customer_metrics AS (
    SELECT customer_id,
           DATE '2011-12-10' - MAX(invoice_date)::date AS recency_days,
           COUNT(DISTINCT invoice) AS frequency,
           SUM(quantity * price) AS monetary
    FROM online_retail_clean
    WHERE customer_id IS NOT NULL
      AND invoice NOT LIKE 'C%' AND quantity > 0 AND price > 0
    GROUP BY customer_id
),
rfm_scores AS (
    SELECT *,
           NTILE(5) OVER (ORDER BY recency_days DESC) AS recency_score,
           NTILE(5) OVER (ORDER BY frequency ASC) AS frequency_score,
           NTILE(5) OVER (ORDER BY monetary ASC) AS monetary_score
    FROM customer_metrics
),
customer_segments AS (
    SELECT *,
           CASE
             WHEN recency_score >= 4 AND frequency_score >= 4 AND monetary_score >= 4
               THEN 'Champions'
             WHEN recency_score >= 3 AND frequency_score >= 4
               THEN 'Loyal Customers'
             WHEN recency_score <= 2 AND (frequency_score >= 4 OR monetary_score >= 4)
               THEN 'At Risk'
             WHEN recency_score = 1 AND frequency_score <= 2 AND monetary_score <= 2
               THEN 'Hibernating'
             ELSE 'Other Customers'
           END AS customer_segment
    FROM rfm_scores
)
SELECT customer_segment,
       COUNT(*) AS total_customers,
       ROUND(AVG(monetary), 2) AS average_customer_revenue,
       ROUND(SUM(monetary), 2) AS total_segment_revenue
FROM customer_segments
GROUP BY customer_segment
ORDER BY total_customers DESC;
