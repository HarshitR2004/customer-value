-- Distribution of value and loyalty segments
SELECT
    value_segment,
    loyalty_segment,
    COUNT(*) AS customer_count
FROM customers
GROUP BY value_segment, loyalty_segment
ORDER BY customer_count DESC;


-- Distribution of customer types
SELECT
    customer_type,
    COUNT(*) AS customer_count,

    ROUND(
            100.0 * COUNT(*) /
            (SELECT COUNT(*) FROM customers),
            2
    ) AS percentage_of_customers

FROM customers
GROUP BY customer_type
ORDER BY customer_count DESC;


-- Value and Loyalty by customer Type
SELECT
    customer_type,

    ROUND(AVG(value_score), 2) AS avg_value_score,
    ROUND(AVG(loyalty_score), 2) AS avg_loyalty_score

FROM customers
GROUP BY customer_type
ORDER BY avg_value_score DESC;


-- Previous purchases by customer Type
SELECT
    customer_type,
    ROUND(AVG(previous_purchases), 2) AS avg_previous_purchases
FROM customers
GROUP BY customer_type
ORDER BY avg_previous_purchases DESC;