-- ============================================================
-- CUSTOMER CHURN SEGMENTATION
-- ============================================================

-- Churn Rate by Customer Segments
WITH segments AS (
    SELECT 'city_tier' AS dimension, city_tier::text AS segment, churn
    FROM customers

    UNION ALL
    SELECT 'preferred_login_device', preferred_login_device, churn
    FROM customers

    UNION ALL
    SELECT 'preferred_payment_mode', preferred_payment_mode, churn
    FROM customers

    UNION ALL
    SELECT 'preferred_order_cat', preferred_order_cat, churn
    FROM customers

    UNION ALL
    SELECT 'gender', gender, churn
    FROM customers

    UNION ALL
    SELECT 'marital_status', marital_status, churn
    FROM customers

    UNION ALL
    SELECT 'tenure_bucket', tenure_bucket, churn
    FROM customers

    UNION ALL
    SELECT 'complain', complain::text, churn
    FROM customers

    UNION ALL
    SELECT 'satisfaction_score', satisfaction_score::text, churn
    FROM customers

    UNION ALL
    SELECT 'number_of_device_registered',
           number_of_device_registered::text, churn
    FROM customers
),

benchmark AS (
    SELECT AVG(churn) AS overall_churn_rate
    FROM customers
)

SELECT
    s.dimension,
    s.segment,
    COUNT(*) AS total_customers,
    SUM(s.churn) AS total_churn,
    ROUND(AVG(s.churn) * 100, 1) AS churn_rate_pct,
    ROUND(
        (AVG(s.churn) - b.overall_churn_rate) * 100, 1
    ) AS difference_pp
FROM segments s
CROSS JOIN benchmark b
GROUP BY
    s.dimension,
    s.segment,
    b.overall_churn_rate
HAVING COUNT(*) >= 100
ORDER BY difference_pp DESC;
