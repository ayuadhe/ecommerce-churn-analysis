-- ============================================================
-- DATABASE SETUP & DATA VALIDATION
-- ============================================================

-- 1. TABLE CREATION
CREATE TABLE customers(
	customer_id varchar(20) PRIMARY KEY,
	churn smallint NOT NULL CHECK(churn IN (0, 1)),
	tenure integer,
	preferred_login_device varchar(30),
	city_tier smallint,
	warehouse_to_home integer,
	preferred_payment_mode varchar(30),
	gender varchar(20),
	hour_spend_on_app integer,
	number_of_device_registered integer,
	preferred_order_cat varchar(30),
	satisfaction_score smallint,
	marital_status varchar(30),
	number_of_address integer,
	complain smallint CHECK(complain IN (0, 1)),
	order_amount_hike_from_ly integer,
	coupon_used integer,
	order_count integer,
	day_since_last_order integer,
	cashback_amount numeric(10, 2),
	tenure_bucket varchar(20)
);

-- 2. TABLE STRUCTURE INSPECTION
SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'customers'
ORDER BY ordinal_position;

-- 3. DATA VALIDATION
-- 3.1 Total Records
SELECT
    COUNT(*) AS total_records
FROM customers;

-- 3.2 Duplicate Customer IDs
SELECT
    customer_id,
    COUNT(*) AS total
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 3.3 Churn Distribution
SELECT
    churn,
    COUNT(*) AS total_customers
FROM customers
GROUP BY churn
ORDER BY churn;

-- 3.4 Missing Values Across All Columns
SELECT
    key AS column_name,
    COUNT(*) AS null_count
FROM customers,
LATERAL jsonb_each(to_jsonb(customers))
WHERE value = 'null'::jsonb
GROUP BY key
ORDER BY null_count DESC;
