SELECT
    distinct
    customer_id,
    first_name,
    last_name,
    email AS customer_email,
    customer_phone,
    customer_city,
    customer_province,
    customer_country,
    customer_created_timestamp,
    customer_updated_timestamp,
    customer_is_active,
    current_timestamp() AS customers_gold_processed_at
FROM 
    {{ ref('obt_b') }}