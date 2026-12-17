-- ============================================================
-- CUSTOMER BEHAVIOR ANALYSIS
-- ============================================================

-- 1. CUSTOMER ENGAGEMENT ANALYSIS
-- 1.1 Churn Rate by Days Since Last Order
SELECT
    CASE
        WHEN day_since_last_order <= 3 THEN '0-3 days'
        WHEN day_since_last_order <= 7 THEN '4-7 days'
        ELSE '8+ days'
    END AS recency_bucket,
    COUNT(*) AS total_customers,
    ROUND(AVG(churn) * 100, 1) AS churn_rate_pct
FROM customers
GROUP BY 1
ORDER BY 1;

-- 1.2 Churn Rate by App Usage
SELECT
    hour_spend_on_app,
    COUNT(*) AS total_customers,
    ROUND(AVG(churn) * 100, 1) AS churn_rate_pct
FROM customers
GROUP BY hour_spend_on_app
ORDER BY hour_spend_on_app;


-- 2. PURCHASE BEHAVIOR ANALYSIS
-- 2.1 Purchase Behavior: Churned vs. Retained Customers
SELECT
    churn,
    COUNT(*) AS total_customers,

    -- Order Behavior
    ROUND(AVG(order_count), 1) AS avg_order_count,
    ROUND(
        PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY order_count)::NUMERIC, 1
    ) AS median_order_count,

    -- Coupon Usage
    ROUND(AVG(coupon_used), 1) AS avg_coupon_used,
    ROUND(
        PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY coupon_used)::NUMERIC, 1
    ) AS median_coupon_used,

    -- Cashback Behavior
    ROUND(AVG(cashback_amount), 2) AS avg_cashback,
    ROUND(
        PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY cashback_amount)::NUMERIC, 2
    ) AS median_cashback,

    -- Spending Behavior
    ROUND(AVG(order_amount_hike_from_ly), 1) AS avg_order_hike,
    ROUND(
        PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY order_amount_hike_from_ly)::NUMERIC, 1
    ) AS median_order_hike

FROM customers
GROUP BY churn
ORDER BY churn;

-- 2.2 Tenure Comparison by Churn Status
SELECT
    churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(tenure), 1) AS avg_tenure,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY tenure) AS median_tenure
FROM customers
GROUP BY churn
ORDER BY churn;


-- 3 CUSTOMER EXPERIENCE ANALYSIS
-- 3.1 Churn Rate by Satisfaction Score
SELECT
    satisfaction_score,
    COUNT(*) AS total_customers,
    SUM(churn) AS total_churn,
    ROUND(AVG(churn) * 100, 1) AS churn_rate_pct
FROM customers
GROUP BY satisfaction_score
ORDER BY satisfaction_score;

-- 3.2 Churn Rate by Complaint Status
SELECT
    complain,
    COUNT(*) AS total_customers,
    SUM(churn) AS total_churn,
    ROUND(AVG(churn) * 100, 1) AS churn_rate_pct
FROM customers
GROUP BY complain
ORDER BY complain;
