/*
    Analytics: LTV Analysis (Deciles)
    Goal: Segment customers into deciles based on Lifetime Value.
*/

WITH ranked_customers AS (
    SELECT
        customer_id,
        full_name,
        lifetime_value,
        lifetime_orders,
        NTILE(10) OVER (ORDER BY lifetime_value DESC) as ltv_decile
    FROM {{ ref('dim_customers') }}
    WHERE lifetime_value > 0 -- Exclude zero-value users from deciles if needed
)

SELECT 
    ltv_decile,
    COUNT(customer_id) as customer_count,
    SUM(lifetime_value) as total_segment_value,
    AVG(lifetime_value) as avg_segment_ltv,
    MIN(lifetime_value) as min_segment_ltv,
    MAX(lifetime_value) as max_segment_ltv
FROM ranked_customers
GROUP BY ltv_decile
ORDER BY ltv_decile ASC;
