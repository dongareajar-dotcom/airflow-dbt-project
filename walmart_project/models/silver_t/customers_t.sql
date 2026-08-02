{{ config(
    materialized='incremental',
    unique_key='customer_id'
) }}

SELECT *,
       current_timestamp() AS updated_at
FROM {{ source('walmart_databricks', 'customers') }}

{% if is_incremental() %}
WHERE updated_timestamp >
(
    SELECT COALESCE(MAX(updated_at), TIMESTAMP('1970-01-01'))
    FROM {{ this }}
)
{% endif %}