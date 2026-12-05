-- Customer Shopping Behavior Analysis (PostgreSQL)
-- Source: one row per customer; Purchase Amount (USD) is the recorded purchase amount.
-- Note: this dataset has no transaction dates, so it cannot measure retention over time,
-- customer lifetime value, or causal effects.

-- Q1. Recorded purchase amount by gender
SELECT gender, SUM(purchase_amount) AS total_purchase_amount
FROM customer
GROUP BY gender
ORDER BY total_purchase_amount DESC;

-- Q2. Customers with a discount whose purchase amount is at least the overall average
SELECT customer_id, purchase_amount
FROM customer
WHERE discount_applied = 'Yes'
  AND purchase_amount >= (SELECT AVG(purchase_amount) FROM customer)
ORDER BY purchase_amount DESC;

-- Q3. Top 5 products by average review rating
SELECT item_purchased,
       ROUND(AVG(review_rating::numeric), 2) AS average_product_rating,
       COUNT(review_rating) AS review_count
FROM customer
WHERE review_rating IS NOT NULL
GROUP BY item_purchased
ORDER BY average_product_rating DESC, review_count DESC
LIMIT 5;

-- Q4. Compare average recorded purchase amount by Standard vs Express shipping
SELECT shipping_type,
       ROUND(AVG(purchase_amount), 2) AS average_purchase_amount,
       COUNT(*) AS customer_count
FROM customer
WHERE shipping_type IN ('Standard', 'Express')
GROUP BY shipping_type
ORDER BY average_purchase_amount DESC;

-- Q5. Compare customer count, average purchase amount, and recorded purchase amount
-- across subscription status. This is not a retention analysis.
SELECT subscription_status,
       COUNT(*) AS customer_count,
       ROUND(AVG(purchase_amount), 2) AS average_purchase_amount,
       ROUND(SUM(purchase_amount), 2) AS total_recorded_purchase_amount
FROM customer
GROUP BY subscription_status
ORDER BY total_recorded_purchase_amount DESC;

-- Q6. Five products with the highest share of records where a discount was applied
SELECT item_purchased,
       ROUND(100.0 * COUNT(*) FILTER (WHERE discount_applied = 'Yes') / COUNT(*), 2) AS discount_share_pct,
       COUNT(*) AS customer_count
FROM customer
GROUP BY item_purchased
ORDER BY discount_share_pct DESC, customer_count DESC
LIMIT 5;

-- Q7. Segment by the number of previous purchases.
-- Do not label any segment "New": the dataset's minimum is 1 and has no first-purchase flag.
WITH customer_segments AS (
    SELECT customer_id,
           CASE
               WHEN previous_purchases = 1 THEN '1 previous purchase'
               WHEN previous_purchases BETWEEN 2 AND 10 THEN '2-10 previous purchases'
               ELSE '11+ previous purchases'
           END AS purchase_history_segment
    FROM customer
)
SELECT purchase_history_segment, COUNT(*) AS customer_count
FROM customer_segments
GROUP BY purchase_history_segment
ORDER BY customer_count DESC;

-- Q8. Top 3 products by record count within each category
WITH product_counts AS (
    SELECT category,
           item_purchased,
           COUNT(*) AS customer_count,
           DENSE_RANK() OVER (PARTITION BY category ORDER BY COUNT(*) DESC) AS product_rank
    FROM customer
    GROUP BY category, item_purchased
)
SELECT category, product_rank, item_purchased, customer_count
FROM product_counts
WHERE product_rank <= 3
ORDER BY category, product_rank, customer_count DESC, item_purchased;

-- Q9. Subscription rate among customers with >5 previous purchases vs all others.
-- This is a cross-sectional association, not evidence of retention or causation.
SELECT
    CASE WHEN previous_purchases > 5 THEN 'More than 5 previous purchases'
         ELSE '5 or fewer previous purchases'
    END AS purchase_history_group,
    COUNT(*) AS customer_count,
    COUNT(*) FILTER (WHERE subscription_status = 'Yes') AS subscribed_customers,
    ROUND(100.0 * COUNT(*) FILTER (WHERE subscription_status = 'Yes') / COUNT(*), 2) AS subscription_rate_pct
FROM customer
GROUP BY purchase_history_group
ORDER BY subscription_rate_pct DESC;

-- Q10. Recorded purchase amount by age group
SELECT age_group,
       SUM(purchase_amount) AS total_recorded_purchase_amount,
       COUNT(*) AS customer_count
FROM customer
GROUP BY age_group
ORDER BY total_recorded_purchase_amount DESC;
