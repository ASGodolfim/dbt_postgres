{% set min_amount = 400 %}

SELECT
{% if min_amount >= 400 %}
'High Priority' as priority_level,
{% else %}
'Standard Priority' as priority_level,
{% endif %}
customer_name,
amount,
{{ convert_to_usd('amount') }} as amount_in_usd,
order_date
FROM {{ source('postgres_data', 'raw_orders') }}
WHERE amount > {{ min_amount }}