

-- Champion customer overview
SELECT
    COUNT(*) AS customer_count,
    ROUND(AVG(value_score), 2) AS avg_value_score,
    ROUND(AVG(loyalty_score), 2) AS avg_loyalty_score,
    ROUND(AVG(previous_purchases), 2) AS avg_previous_purchases,
    ROUND(AVG(review_rating), 2) AS avg_review_rating
FROM customers
WHERE customer_type = 'champions';


-- Age distribution of champions
SELECT
    age_group,
    COUNT(*) AS customer_count,

    ROUND( 100.0 * COUNT(*) /
            (SELECT COUNT(*)
                FROM customers
                WHERE customer_type = 'champions'
            ),2
    ) AS customer_percentage
FROM customers
WHERE customer_type = 'champions'
GROUP BY age_group
ORDER BY customer_count DESC;


-- Gender distribution of champions
SELECT
    gender,
    COUNT(*) AS customer_count,

    ROUND( 100.0 * COUNT(*) /
            (
                SELECT COUNT(*)
                FROM customers
                WHERE customer_type = 'champions'
            ),
            2
    ) AS customer_percentage
FROM customers
WHERE customer_type = 'champions'
GROUP BY gender
ORDER BY customer_count DESC;



-- Geographic distribution of champions
SELECT
    location,
    COUNT(*) AS customer_count,

    ROUND( 100.0 * COUNT(*) /
            (
                SELECT COUNT(*)
                FROM customers
                WHERE customer_type = 'champions'
            ),
            2
    ) AS customer_percentage
FROM customers
WHERE customer_type = 'champions'
GROUP BY location
ORDER BY customer_count DESC;


-- Category preference of champions
SELECT
    item_purchased,
    COUNT(*) AS customer_count,

    ROUND( 100.0 * COUNT(*) /
            (
                SELECT COUNT(*)
                FROM customers
                WHERE customer_type = 'champions'
            ),
            2
    ) AS customer_percentage

FROM customers
WHERE customer_type = 'champions'
GROUP BY item_purchased
ORDER BY customer_count DESC;


-- Preferred payment methods of champions
SELECT
    payment_method,
    COUNT(*) AS customer_count,

    ROUND( 100.0 * COUNT(*) /
            (
                SELECT COUNT(*)
                FROM customers
                WHERE customer_type = 'champions'
            ),
            2
    ) AS customer_percentage

FROM customers
WHERE customer_type = 'champions'
GROUP BY payment_method
ORDER BY customer_count DESC;



-- Preferred shipping types of champions
SELECT
    shipping_type,
    COUNT(*) AS customer_count,

    ROUND( 100.0 * COUNT(*) /
            (
                SELECT COUNT(*)
                FROM customers
                WHERE customer_type = 'champions'
            ),
            2
    ) AS customer_percentage

FROM customers
WHERE customer_type = 'champions'
GROUP BY shipping_type
ORDER BY customer_count DESC;



-- Champions vs Low Engagement comparison
SELECT
    customer_type,
    COUNT(*) AS customer_count,
    ROUND(AVG(value_score), 2) AS avg_value_score,
    ROUND(AVG(loyalty_score), 2) AS avg_loyalty_score,
    ROUND(AVG(previous_purchases), 2) AS avg_previous_purchases,
    ROUND(AVG(review_rating), 2) AS avg_review_rating
FROM customers
WHERE customer_type IN (
                        'champions',
                        'low_engagement'
    )

GROUP BY customer_type;

-- Champion demographic profile

SELECT
    age_group,
    gender,
    COUNT(*) AS customer_count,
    ROUND(AVG(value_score), 2) AS avg_value_score,
    ROUND(AVG(loyalty_score), 2) AS avg_loyalty_score,
    ROUND(AVG(previous_purchases), 2) AS avg_previous_purchases
FROM customers
WHERE customer_type = 'champions'
GROUP BY age_group, gender
ORDER BY avg_value_score DESC;


-- Complete customer type comparison

SELECT
    customer_type,
    COUNT(*) AS customer_count,
    ROUND(AVG(value_score), 2) AS avg_value_score,
    ROUND(AVG(loyalty_score), 2) AS avg_loyalty_score,
    ROUND(AVG(previous_purchases), 2) AS avg_previous_purchases,
    ROUND(AVG(review_rating), 2) AS avg_review_rating
FROM customers
GROUP BY customer_type
ORDER BY avg_value_score DESC;