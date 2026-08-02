SELECT
    order_id,
    order_item_id,
    order_item_product_id AS product_id,
    customer_id,
    store_id,
    total_amount,
    quantity,
    unit_price,
    line_amount
FROM {{ ref('obt_b') }}


