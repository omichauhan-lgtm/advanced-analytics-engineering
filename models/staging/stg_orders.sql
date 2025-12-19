/*
    Staging: Orders
    Goal: Clean raw order data, handle duplicates, and cast types.
    Source: raw_orders
*/

WITH source AS (
    SELECT * FROM raw_orders
),

deduplicated AS (
    SELECT
        order_id,
        customer_id,
        status,
        -- Remove currency symbols and cast
        CAST(REPLACE(total_amount, '$', '') AS DECIMAL(10,2)) AS total_amount,
        CAST(order_date AS TIMESTAMP) AS order_date,
        updated_at,
        ROW_NUMBER() OVER (
            PARTITION BY order_id 
            ORDER BY updated_at DESC
        ) as row_num
    FROM source
)

SELECT
    order_id,
    customer_id,
    order_date,
    status,
    total_amount,
    -- Add metadata
    CURRENT_TIMESTAMP AS dbt_loaded_at
FROM deduplicated
WHERE row_num = 1
  AND status != 'cancelled'; -- Business rule: Exclude cancelled orders early
