-- Assessment Q4
-- Estimate CLV based on tenure and transaction volume

WITH customer_metrics AS (
    SELECT
        u.id AS customer_id,
        u.name,
        TIMESTAMPDIFF(MONTH, u.date_joined, CURDATE()) AS tenure_months,
        COUNT(s.id) AS total_transactions,
        AVG(s.confirmed_amount * 0.001) / 100 AS avg_profit_per_transaction
    FROM users_customuser u
    LEFT JOIN savings_savingsaccount s
        ON u.id = s.owner_id
        AND s.confirmed_amount > 0
    GROUP BY u.id, u.name, u.date_joined
)

SELECT
    customer_id,
    name,
    tenure_months,
    total_transactions,
    
    ROUND(
        (total_transactions / NULLIF(tenure_months, 0)) 
        * 12 
        * avg_profit_per_transaction,
    2) AS estimated_clv

FROM customer_metrics
ORDER BY estimated_clv DESC;
