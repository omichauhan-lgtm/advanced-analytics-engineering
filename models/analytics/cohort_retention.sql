/*
    Analytics: Cohort Retention
    Goal: Track user retention month over month.
*/

WITH cohorts AS (
    SELECT
        customer_id,
        MIN(DATE_TRUNC('month', first_order_date)) as cohort_month
    FROM {{ ref('dim_customers') }}
    GROUP BY customer_id
),

activity AS (
    SELECT
        o.customer_id,
        DATE_TRUNC('month', o.order_date) as activity_month,
        c.cohort_month
    FROM {{ ref('fact_orders') }} o
    JOIN cohorts c ON o.customer_id = c.customer_id
),

retention_counts AS (
    SELECT 
        cohort_month,
        activity_month,
        -- Calculate "Month Number" (0 = first month, 1 = second month...)
        DATEDIFF('month', cohort_month, activity_month) as month_number,
        COUNT(DISTINCT customer_id) as active_users
    FROM activity
    GROUP BY 1, 2, 3
)

SELECT
    cohort_month,
    month_number,
    active_users,
    -- Calculate retention rate (percentage of original cohort size)
    active_users::FLOAT / FIRST_VALUE(active_users) OVER (PARTITION BY cohort_month ORDER BY month_number) as retention_rate
FROM retention_counts
ORDER BY cohort_month, month_number;
