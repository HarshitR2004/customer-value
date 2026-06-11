-- Customer distribution by location
SELECT
    location,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM customers), 2) AS customer_percentage
FROM customers
GROUP BY location
ORDER BY customer_count DESC;


-- Average customer quality by location
SELECT
    location,
    ROUND(AVG(value_score), 2) AS avg_value_score,
    ROUND(AVG(loyalty_score), 2) AS avg_loyalty_score
FROM customers
GROUP BY location
ORDER BY avg_value_score DESC;


-- Customer type distribution within each location
SELECT
    location,
    customer_type,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY location), 2) AS customer_percentage
FROM customers
GROUP BY location, customer_type
ORDER BY location, customer_percentage DESC;


-- Percentage of Champions by location
SELECT
    location,
    ROUND(100.0 * SUM(CASE WHEN customer_type = 'champions' THEN 1 ELSE 0 END) / COUNT(*), 2) AS champions_pct
FROM customers
GROUP BY location
ORDER BY champions_pct DESC;

