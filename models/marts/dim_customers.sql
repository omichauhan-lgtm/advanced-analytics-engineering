/*
    Mart: Dim Customers
    Goal: 360-degree customer view with lifetime metrics.
*/

WITH customers AS (
    SELECT * FROM {{ ref('stg_customers') }}
),

orders AS (
    SELECT * FROM {{ ref('stg_orders') }}
),

customer_stats AS (
    SELECT
        customer_id,
        MIN(order_date) AS first_order_date,
        MAX(order_date) AS last_order_date,
        COUNT(DISTINCT order_id) AS lifetime_orders,
        SUM(total_amount) AS lifetime_value,
        AVG(total_amount) AS aov -- Average Order Value
    FROM orders
    GROUP BY customer_id
)

SELECT
    c.customer_id,
    c.full_name,
    c.email,
    c.city,
    c.country,
    c.signup_date,
    COALESCE(s.lifetime_orders, 0) as lifetime_orders,
    COALESCE(s.lifetime_value, 0) as lifetime_value,
    COALESCE(s.aov, 0) as avg_order_value,
    s.first_order_date,
    s.last_order_date,
    -- Recency Calculation (assuming 'current' analysis date)
    DATEDIFF('day', s.last_order_date, CURRENT_DATE) as days_since_last_order
FROM customers c
LEFT JOIN customer_stats s
  ON c.customer_id = s.customer_id;
