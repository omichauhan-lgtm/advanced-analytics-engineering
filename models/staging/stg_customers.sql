/*
    Staging: Customers
    Goal: Standardize customer profiles.
    Source: raw_customers
*/

WITH source AS (
    SELECT * FROM raw_customers
),

cleaned AS (
    SELECT
        customer_id,
        INITCAP(first_name) AS first_name,
        INITCAP(last_name) AS last_name,
        LOWER(TRIM(email)) AS email,
        city,
        state,
        country,
        CAST(signup_date AS DATE) AS signup_date
    FROM source
)

SELECT
    customer_id,
    first_name || ' ' || last_name AS full_name,
    email,
    city,
    state,
    country,
    signup_date
FROM cleaned
WHERE email IS NOT NULL
  AND email LIKE '%@%'; -- Basic data quality check
