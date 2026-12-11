-- ============================================================
-- CUSTOMER CHURN RATE BY CUSTOMER PROFILE
-- ============================================================

-- 1. Churn Rate by Tenure
SELECT
    tenure,
    COUNT(*) AS total_customers,
    SUM(churn) AS total_churn,
    ROUND(AVG(churn) * 100, 1) AS churn_rate_pct
FROM customers
GROUP BY tenure
ORDER BY churn_rate_pct DESC;

-- 2. Churn Rate by City Tier
SELECT
    city_tier,
    COUNT(*) AS total_customers,
    SUM(churn) AS total_churn,
    ROUND(AVG(churn) * 100, 1) AS churn_rate_pct
FROM customers
GROUP BY city_tier
ORDER BY churn_rate_pct DESC;

-- 3. Churn Rate by Gender
SELECT
    gender,
    COUNT(*) AS total_customers,
    SUM(churn) AS total_churn,
    ROUND(AVG(churn) * 100, 1) AS churn_rate_pct
FROM customers
GROUP BY gender
ORDER BY churn_rate_pct DESC;

-- 4. Churn Rate by Marital Status
SELECT
    marital_status,
    COUNT(*) AS total_customers,
    SUM(churn) AS total_churn,
    ROUND(AVG(churn) * 100, 1) AS churn_rate_pct
FROM customers
GROUP BY marital_status
ORDER BY churn_rate_pct DESC;

-- 5. Churn Rate by Preferred Login Device
SELECT
    preferred_login_device,
    COUNT(*) AS total_customers,
    SUM(churn) AS total_churn,
    ROUND(AVG(churn) * 100, 1) AS churn_rate_pct
FROM customers
GROUP BY preferred_login_device
ORDER BY churn_rate_pct DESC;

-- 6. Churn Rate by Preferred Payment Mode
SELECT
    preferred_payment_mode,
    COUNT(*) AS total_customers,
    SUM(churn) AS total_churn,
    ROUND(AVG(churn) * 100, 1) AS churn_rate_pct
FROM customers
GROUP BY preferred_payment_mode
ORDER BY churn_rate_pct DESC;

-- 7. Churn Rate by Preferred Order Category
SELECT
    preferred_order_cat,
    COUNT(*) AS total_customers,
    SUM(churn) AS total_churn,
    ROUND(AVG(churn) * 100, 1) AS churn_rate_pct
FROM customers
GROUP BY preferred_order_cat
ORDER BY churn_rate_pct DESC;
