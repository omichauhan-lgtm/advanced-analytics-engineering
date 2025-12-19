/*
    Mart: Fact Orders
    Goal: Transactional grain. One row per order.
*/

WITH orders AS (
    SELECT * FROM {{ ref('stg_orders') }}
)

SELECT
    order_id,
    customer_id,
    order_date,
    status,
    total_amount AS revenue,
    -- Time-based dimensions for easy analysis
    DATE_TRUNC('month', order_date) AS order_month,
    DATE_TRUNC('year', order_date) AS order_year,
    EXTRACT(DOW FROM order_date) AS day_of_week
FROM orders;
