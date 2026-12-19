CREATE DATABASE fraud_project;

select *
from fraud_project.fraud_data;

SELECT 
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS total_fraud_cases,
    ROUND(SUM(is_fraud) * 100.0 / COUNT(*), 2) AS fraud_rate_pct,
    ROUND(SUM(fraud_amount_lost), 2) AS total_money_lost
FROM fraud_data;

SELECT 
    fraud_type,
    COUNT(*) AS fraud_cases,
    ROUND(SUM(fraud_amount_lost), 2) AS total_loss,
    ROUND(AVG(transaction_amount), 2) AS avg_fraud_amount
FROM fraud_data
WHERE is_fraud = 1
GROUP BY fraud_type
ORDER BY total_loss DESC;

SELECT 
    merchant_category,
    COUNT(*) AS total_txns,
    SUM(is_fraud) AS fraud_cases,
    ROUND(SUM(is_fraud) * 100.0 / COUNT(*), 2) AS fraud_rate_pct,
    ROUND(SUM(fraud_amount_lost), 2) AS total_loss
FROM fraud_data
GROUP BY merchant_category
ORDER BY fraud_rate_pct DESC;

SELECT 
    CASE 
        WHEN transaction_amount < 100 THEN 'Low'
        WHEN transaction_amount BETWEEN 100 AND 500 THEN 'Medium'
        ELSE 'High'
    END AS amount_bracket,
    COUNT(*) AS total_txns,
    SUM(is_fraud) AS fraud_cases,
    ROUND(SUM(is_fraud) * 100.0 / COUNT(*), 2) AS fraud_rate_pct
FROM fraud_data
GROUP BY amount_bracket
ORDER BY fraud_rate_pct DESC;

WITH customer_summary AS (
    SELECT 
        customer_id,
        COUNT(*) AS total_txns,
        SUM(is_fraud) AS fraud_cases,
        ROUND(SUM(fraud_amount_lost), 2) AS total_loss
    FROM fraud_data
    GROUP BY customer_id
)
SELECT *
FROM customer_summary
WHERE fraud_cases > 1
ORDER BY total_loss DESC
LIMIT 10;







