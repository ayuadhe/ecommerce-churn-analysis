-- ============================================================
-- OVERALL CUSTOMER CHURN SUMMARY
-- ============================================================

SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 1) AS churned_customers,
    COUNT(*) FILTER (WHERE churn = 0) AS retained_customers,
    ROUND(100.0 * AVG(churn), 1) AS churn_rate_pct,
    ROUND(100.0 * (1 - AVG(churn)), 1) AS retention_rate_pct
FROM customers;
