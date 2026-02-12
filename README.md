# DataAnalytics-Assessment

## Overview

This assessment evaluates SQL proficiency in data retrieval, aggregation, joins, subqueries, and business problem-solving using relational databases.

The database contains the following tables:

- users_customuser
- savings_savingsaccount
- plans_plan
- withdrawals_withdrawal

All monetary values are stored in kobo and were converted to naira where necessary.

---

## Question 1 – High-Value Customers with Multiple Products

Approach:

- Joined users_customuser with plans_plan using owner_id.
- Joined savings_savingsaccount using plan_id to ensure accurate deposit tracking.
- Counted savings plans using is_regular_savings = 1.
- Counted investment plans using is_a_fund = 1.
- Used SUM(confirmed_amount) to calculate total deposits.
- Used HAVING to filter customers who have at least one savings and one investment plan.
- Sorted results by total deposits in descending order.

Key SQL Concepts Used:
- JOIN
- GROUP BY
- HAVING
- CASE statements
- Aggregation functions

---

## Question 2 – Transaction Frequency Analysis

Approach:

- Grouped transactions by customer and month using DATE_FORMAT.
- Counted transactions per month.
- Calculated the average monthly transactions per customer.
- Categorized customers into:
  - High Frequency (≥ 10)
  - Medium Frequency (3–9)
  - Low Frequency (≤ 2)
- Aggregated customers by frequency category.

Key SQL Concepts Used:
- CTE (WITH clause)
- GROUP BY
- CASE statements
- AVG and COUNT

---

## Question 3 – Account Inactivity Alert

Approach:

- Joined plans_plan with savings_savingsaccount.
- Used MAX(transaction_date) to find last inflow per plan.
- Calculated inactivity using DATEDIFF(CURDATE(), last_transaction_date).
- Filtered accounts with inactivity greater than 365 days.

Key SQL Concepts Used:
- LEFT JOIN
- MAX()
- DATEDIFF()
- Filtering using WHERE

---

## Question 4 – Customer Lifetime Value (CLV) Estimation

Approach:

- Calculated tenure using TIMESTAMPDIFF(MONTH, date_joined, CURDATE()).
- Counted total transactions per customer.
- Calculated profit per transaction as 0.1% of transaction value.
- Applied the CLV formula:
  
  CLV = (total_transactions / tenure_months) × 12 × avg_profit_per_transaction

- Used NULLIF to prevent division by zero.
- Sorted customers by estimated CLV in descending order.

Key SQL Concepts Used:
- TIMESTAMPDIFF
- Aggregation
- NULLIF
- Arithmetic calculations
- ORDER BY

---

## Challenges Encountered

- Handling monetary values stored in kobo.
- Preventing duplicate counts due to joins.
- Avoiding division by zero in CLV calculation.
- Ensuring accurate grouping and aggregation logic.

---

## Conclusion

This assessment demonstrates the ability to:

- Write optimized SQL queries
- Work with relational joins
- Perform aggregation and categorization
- Apply business logic to analytical problems
