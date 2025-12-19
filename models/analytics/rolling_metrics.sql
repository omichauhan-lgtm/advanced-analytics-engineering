/*
    Analytics: Rolling Metrics
    Goal: Calculate 30-day rolling revenue to smooth out volatility.
*/

WITH daily_revenue AS (
    SELECT
        CAST(order_date AS DATE) as order_day,
        SUM(revenue) as daily_revenue
    FROM {{ ref('fact_orders') }}
    GROUP BY 1
)

SELECT
    order_day,
    daily_revenue,
    SUM(daily_revenue) OVER (
        ORDER BY order_day
        ROWS BETWEEN 29 PRECEDING AND CURRENT ROW
    ) as rolling_30d_revenue,
    AVG(daily_revenue) OVER (
        ORDER BY order_day
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ) as rolling_7d_avg
FROM daily_revenue
ORDER BY order_day DESC;
