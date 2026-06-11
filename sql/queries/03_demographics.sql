-- Age group distribution
SELECT
    age_group,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM customers), 2) AS customer_percentage
FROM customers
GROUP BY age_group
ORDER BY customer_count DESC;


-- Gender distribution
SELECT
    gender,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM customers), 2) AS customer_percentage
FROM customers
GROUP BY gender
ORDER BY customer_count DESC;


-- Customer type distribution within each age group
SELECT
    age_group,
    customer_type,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY age_group), 2) AS customer_percentage
FROM customers
GROUP BY age_group, customer_type
ORDER BY age_group, customer_percentage DESC;


-- Customer type distribution within each gender
SELECT
    gender,
    customer_type,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY gender), 2) AS customer_percentage
FROM customers
GROUP BY gender, customer_type
ORDER BY gender, customer_percentage DESC;


-- Average customer quality by age group
SELECT
    age_group,
    ROUND(AVG(value_score), 2) AS avg_value_score,
    ROUND(AVG(loyalty_score), 2) AS avg_loyalty_score
FROM customers
GROUP BY age_group
ORDER BY avg_value_score DESC;


-- Average customer quality by gender
SELECT
    gender,
    ROUND(AVG(value_score), 2) AS avg_value_score,
    ROUND(AVG(loyalty_score), 2) AS avg_loyalty_score
FROM customers
GROUP BY gender
ORDER BY avg_value_score DESC;


-- Percentage of Champions by age group
SELECT
    age_group,
    ROUND(100.0 * SUM(CASE WHEN customer_type = 'champions' THEN 1 ELSE 0 END) / COUNT(*), 2) AS champions_pct
FROM customers
GROUP BY age_group
ORDER BY champions_pct DESC;


-- Percentage of Champions by gender
SELECT
    gender,
    ROUND(100.0 * SUM(CASE WHEN customer_type = 'champions' THEN 1 ELSE 0 END) / COUNT(*), 2) AS champions_pct
FROM customers
GROUP BY gender
ORDER BY champions_pct DESC;



-- Age-gender Combinations
SELECT
    age_group,
    gender,
    COUNT(*) AS customer_count,
    ROUND(AVG(value_score), 2) AS avg_value_score,
    ROUND(AVG(loyalty_score), 2) AS avg_loyalty_score,
    ROUND(100.0 * SUM(CASE WHEN customer_type = 'champions' THEN 1 ELSE 0 END) / COUNT(*), 2) AS champions_pct
FROM customers
GROUP BY age_group, gender
ORDER BY champions_pct DESC;