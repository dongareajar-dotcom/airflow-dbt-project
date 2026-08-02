{{ config(
    materialized='incremental',
    unique_key='employee_id'
) }}

SELECT *,
       current_timestamp() AS updated_at
FROM {{ source('walmart_databricks', 'employees') }}

{% if is_incremental() %}
WHERE updated_timestamp >
(
    SELECT COALESCE(MAX(updated_at), TIMESTAMP('1970-01-01'))
    FROM {{ this }}
)
{% endif %}
