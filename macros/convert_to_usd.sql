{% macro convert_to_usd(column_name) %}
    ({{ column_name }} / 5.20)::numeric(16,2)
{% endmacro %}