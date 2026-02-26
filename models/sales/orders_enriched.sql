{{config(materialized='incremental') }}

SELECT
orders.order_id,
orders.customer_name,
orders.amount,
cat.category_name,
orders.order_date
FROM {{ source('postgres_data', 'raw_orders') }} as orders
LEFT JOIN {{ ref('categories') }} as cat
ON orders.category_id = cat.id 
 {% if is_incremental() %}
WHERE orders.order_date > (SELECT MAX(order_date) FROM {{ this }})
{% endif %}
