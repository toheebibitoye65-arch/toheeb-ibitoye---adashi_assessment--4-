-- Assessment Q2
-- Categorize customers by average monthly transaction frequency

WITH monthly_transactions AS (
    SELECT
        owner_id,
        DATE_FORMAT(transaction_date, '%Y-%m') AS txn_month,
        COUNT(*) AS transactions_per_month
    FROM savings_savingsaccount
    WHERE confirmed_amount > 0
    GROUP BY owner_id, txn_month
),

avg_transactions AS (
    SELECT
        owner_id,
        AVG(transactions_per_month) AS avg_transactions_per_month
    FROM monthly_transactions
    GROUP BY owner_id
)

SELECT
    CASE
        WHEN avg_transactions_per_month >= 10 THEN 'High Frequency'
        WHEN avg_transactions_per_month BETWEEN 3 AND 9 THEN 'Medium Frequency'
        ELSE 'Low Frequency'
    END AS frequency_category,
    
    COUNT(*) AS customer_count,
    ROUND(AVG(avg_transactions_per_month), 2) AS avg_transactions_per_month

FROM avg_transactions
GROUP BY frequency_category;
