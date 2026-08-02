{% set configs = [

{
    "table": ref('orders_t'),
    "columns": "
        o.order_id,
        o.store_id,
        o.customer_id,
        o.order_timestamp,
        o.payment_method,
        o.order_status,
        o.total_amount,
        o.created_timestamp as order_created_timestamp,
        o.updated_timestamp as order_updated_timestamp,
        o.is_active as order_is_active,
        o.updated_at as order_updated_at
    ",
    "alias": "o"
},

{
    "table": ref('customers_t'),
    "columns": "
        c.customer_id as customer_key,
        c.first_name,
        c.last_name,
        c.email,
        c.phone as customer_phone,
        c.city as customer_city,
        c.province as customer_province,
        c.country as customer_country,
        c.created_timestamp as customer_created_timestamp,
        c.updated_timestamp as customer_updated_timestamp,
        c.is_active as customer_is_active,
        c.updated_at as customer_updated_at
    ",
    "alias": "c",
    "join_condition": "o.customer_id = c.customer_id"
},

{
    "table": ref('order_items_'),
    "columns": "
        oi.order_item_id,
        oi.order_id as order_item_order_id,
        oi.product_id as order_item_product_id,
        oi.quantity,
        oi.unit_price,
        oi.line_amount,
        oi.created_timestamp as order_item_created_timestamp,
        oi.updated_timestamp as order_item_updated_timestamp,
        oi.is_active as order_item_is_active,
        oi.updated_at as order_item_updated_at
    ",
    "alias": "oi",
    "join_condition": "o.order_id = oi.order_id"
},

{
    "table": ref('products_t'),
    "columns": "
        p.product_id as product_key,
        p.product_name,
        p.category,
        p.brand,
        p.price,
        p.created_timestamp as product_created_timestamp,
        p.updated_timestamp as product_updated_timestamp,
        p.is_active as product_is_active,
        p.updated_at as product_updated_at
    ",
    "alias": "p",
    "join_condition": "oi.product_id = p.product_id"
},

{
    "table": ref('stores_t'),
    "columns": "
        s.store_id as store_key,
        s.store_name,
        s.city as store_city,
        s.province as store_province,
        s.country as store_country,
        s.created_timestamp as store_created_timestamp,
        s.updated_timestamp as store_updated_timestamp,
        s.is_active as store_is_active,
        s.updated_at as store_updated_at
    ",
    "alias": "s",
    "join_condition": "o.store_id = s.store_id"
}

] %}

SELECT

{% for config in configs %}
    {{ config["columns"] }}{% if not loop.last %},{% endif %}
{% endfor %}

FROM

{% for config in configs %}
    {% if loop.first %}
        {{ config["table"] }} AS {{ config["alias"] }}
    {% else %}
        LEFT JOIN {{ config["table"] }} AS {{ config["alias"] }}
        ON {{ config["join_condition"] }}
    {% endif %}
{% endfor %}