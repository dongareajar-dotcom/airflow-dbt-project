SELECT
    store_key,
    store_name,
    store_city,
    store_province,
    store_country,
    store_created_timestamp,
    store_updated_timestamp,
    store_is_active,
    current_timestamp() AS store_gold_processed_at
FROM {{ ref('obt_b') }}