-- Category distribution
SELECT
    item_purchased,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) /(SELECT COUNT(*) FROM customers),2) AS customer_percentage
FROM customers
GROUP BY item_purchased
ORDER BY customer_count DESC;

-- Average customer quality by category
SELECT
    item_purchased,
    ROUND(AVG(value_score), 2) AS avg_value_score,
    ROUND(AVG(loyalty_score), 2) AS avg_loyalty_score
FROM customers
GROUP BY item_purchased
ORDER BY avg_value_score DESC;

-- Customer type distribution by category
SELECT
    item_purchased,
    customer_type,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) /SUM(COUNT(*)) OVER (PARTITION BY item_purchased),2) AS customer_percentage
FROM customers
GROUP BY item_purchased, customer_type
ORDER BY item_purchased, customer_percentage DESC;

-- Average previous purchases by category
SELECT
    item_purchased,
    ROUND(AVG(previous_purchases),2) AS avg_previous_purchases
FROM customers
GROUP BY item_purchased
ORDER BY avg_previous_purchases DESC;


-- Champions percentage by category
SELECT
    item_purchased,
    ROUND(100.0 *SUM(CASE WHEN customer_type = 'champions' THEN 1 ELSE 0 END)/COUNT(*),2) AS champions_pct
FROM customers
GROUP BY item_purchased
ORDER BY champions_pct DESC;

-- Low Value percentage by category
SELECT
    item_purchased,
    ROUND(100.0 *SUM(CASE WHEN customer_type = 'low_engagement' THEN 1 ELSE 0 END)/COUNT(*),2) AS low_engagement_pct
FROM customers
GROUP BY item_purchased
ORDER BY low_engagement_pct DESC;