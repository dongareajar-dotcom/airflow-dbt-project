SELECT
    distinct
    employee_id,
    store_id,
    first_name,
    last_name,
    email,
    job_title,
    salary,
    created_timestamp AS employee_created_timestamp,
    updated_timestamp AS employee_updated_timestamp,
    is_active AS employee_is_active,
    current_timestamp() AS employee_gold_processed_at
FROM walmart.dbt_schema_silver_t.employees_t