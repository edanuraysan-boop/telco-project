-- =====================================================
-- 1.1 - Customers Subscribed to the "Kobiye Destek" Tariff
-- =====================================================
/*
This query was prepared to list customers subscribed to the "Kobiye Destek" tariff.
The customers and tariffs tables are combined using INNER JOIN.
Only customers with the related tariff are filtered using the WHERE condition.
*/
SELECT c.*
FROM customers c
JOIN tariffs t ON c.tariff_id = t.tariff_id
WHERE t.name = 'Kobiye Destek';


-- =====================================================
-- 1.2 - Newest Customer in the "Kobiye Destek" Tariff
-- =====================================================
/*
This query was written to find the newest customer subscribed to the "Kobiye Destek" tariff.
Customers are sorted by registration date in descending order.
FETCH FIRST 1 ROW ONLY is used to return the most recent customer record.
*/
SELECT c.*
FROM customers c
JOIN tariffs t ON c.tariff_id = t.tariff_id
WHERE t.name = 'Kobiye Destek'
ORDER BY c.signup_date DESC
FETCH FIRST 1 ROW ONLY;


-- =====================================================
-- 2.1 - Customer Distribution Across Tariffs
-- =====================================================
/*
This query was prepared to analyze the distribution of customers across tariffs.
The number of customers for each tariff is calculated using the COUNT function.
Results are grouped by tariff using GROUP BY.
*/
SELECT t.name AS tariff_name,
       COUNT(c.customer_id) AS customer_count
FROM tariffs t
LEFT JOIN customers c
ON t.tariff_id = c.tariff_id
GROUP BY t.name
ORDER BY customer_count DESC;


-- =====================================================
-- 3.1 - Oldest Registered Customers
-- =====================================================
/*
This query was written to find the oldest registered customers in the dataset.
The MIN function is used to determine the earliest registration date.
All customers with this registration date are included in the result.
*/
SELECT *
FROM customers
WHERE signup_date = (
    SELECT MIN(signup_date)
    FROM customers
);


-- =====================================================
-- 3.2 - City-Based Distribution of the Oldest Customers
-- =====================================================
/*
This query was prepared to analyze the city-based distribution of the oldest customers.
First, the earliest registration date is found, then customers with that date are filtered.
The total number of customers per city is calculated using GROUP BY.
*/
SELECT city,
       COUNT(*) AS customer_count
FROM customers
WHERE signup_date = (
    SELECT MIN(signup_date)
    FROM customers
)
GROUP BY city
ORDER BY customer_count DESC;


-- =====================================================
-- 4.1 - Customers with Missing Monthly Records
-- =====================================================
/*
This query was written to identify customers with missing monthly usage records.
The customers and monthly_stats tables are combined using LEFT JOIN.
Customers without a corresponding record in monthly_stats are identified using NULL control.
*/
SELECT c.customer_id,
       c.name,
       c.city
FROM customers c
LEFT JOIN monthly_stats m
ON c.customer_id = m.customer_id
WHERE m.customer_id IS NULL;


-- =====================================================
-- 4.2 - City Distribution of Customers with Missing Records
-- =====================================================
/*
This query analyzes the city distribution of customers with missing monthly usage records.
Customers with missing records are identified using LEFT JOIN and NULL control.
The number of customers per city is calculated using GROUP BY.
*/
SELECT c.city,
       COUNT(*) AS missing_customer_count
FROM customers c
LEFT JOIN monthly_stats m
ON c.customer_id = m.customer_id
WHERE m.customer_id IS NULL
GROUP BY c.city
ORDER BY missing_customer_count DESC;


-- =====================================================
-- 5.1 - Customers Using at Least 75% of Their Data Limit
-- =====================================================
/*
This query was prepared to identify customers who used at least 75% of their data limit.
The customers, tariffs, and monthly_stats tables are combined using JOIN operations.
Filtering is performed by comparing usage amount with the tariff data limit.
*/
SELECT c.customer_id,
       c.name,
       t.name AS tariff_name,
       m.data_usage,
       t.data_limit
FROM customers c
JOIN tariffs t
ON c.tariff_id = t.tariff_id
JOIN monthly_stats m
ON c.customer_id = m.customer_id
WHERE m.data_usage >= t.data_limit * 0.75;


-- =====================================================
-- 5.2 - Customers Who Reached Package Limits
-- =====================================================
/*
This query was written to identify customers who fully consumed their package limits.
Data, minute, and SMS usage values are compared with tariff limits.
Customers exceeding at least one limit are included in the result list.
*/
SELECT c.customer_id,
       c.name,
       t.name AS tariff_name,
       m.data_usage,
       t.data_limit,
       m.minute_usage,
       t.minute_limit,
       m.sms_usage,
       t.sms_limit
FROM customers c
JOIN tariffs t
ON c.tariff_id = t.tariff_id
JOIN monthly_stats m
ON c.customer_id = m.customer_id
WHERE m.data_usage >= t.data_limit
   OR m.minute_usage >= t.minute_limit
   OR m.sms_usage >= t.sms_limit;


-- =====================================================
-- 6.1 - Customers with Unpaid or Late Payments
-- =====================================================
/*
This query was prepared to find customers with unpaid or delayed payment statuses.
The payment_status field in the monthly_stats table is used for filtering.
Customer information and payment status are displayed together in the results.
*/
SELECT c.customer_id,
       c.name,
       c.city,
       m.payment_status
FROM customers c
JOIN monthly_stats m
ON c.customer_id = m.customer_id
WHERE m.payment_status IN ('UNPAID', 'LATE');


-- =====================================================
-- 6.2 - Distribution of Payment Statuses by Tariff
-- =====================================================
/*
This query was written to analyze the distribution of payment statuses across tariffs.
The customers, tariffs, and monthly_stats tables are combined using JOIN operations.
The total number of payment statuses for each tariff is calculated using GROUP BY.
*/
SELECT t.name AS tariff_name,
       m.payment_status,
       COUNT(*) AS customer_count
FROM customers c
JOIN tariffs t
ON c.tariff_id = t.tariff_id
JOIN monthly_stats m
ON c.customer_id = m.customer_id
GROUP BY t.name, m.payment_status
ORDER BY t.name, m.payment_status;