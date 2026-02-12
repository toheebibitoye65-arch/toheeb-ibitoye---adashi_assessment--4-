-- Assessment Q3
-- Plans with no inflow transactions in the last 365 days

WITH last_transactions AS (
    SELECT
        p.id AS plan_id,
        p.owner_id,
        CASE
            WHEN p.is_regular_savings = 1 THEN 'Savings'
            WHEN p.is_a_fund = 1 THEN 'Investment'
            ELSE 'Other'
        END AS type,
        MAX(s.transaction_date) AS last_transaction_date
    FROM plans_plan p
    LEFT JOIN savings_savingsaccount s
        ON p.id = s.plan_id
        AND s.confirmed_amount > 0
    GROUP BY p.id, p.owner_id, type
)

SELECT
    plan_id,
    owner_id,
    type,
    last_transaction_date,
    DATEDIFF(CURDATE(), last_transaction_date) AS inactivity_days

FROM last_transactions

WHERE 
    last_transaction_date IS NOT NULL
    AND DATEDIFF(CURDATE(), last_transaction_date) > 365;
