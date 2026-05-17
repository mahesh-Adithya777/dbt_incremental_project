{{ config(
    materialized='incremental',
    unique_key='order_id',
    incremental_strategy='merge',
    on_schema_change='sync_all_columns'
) }}

SELECT
    o.order_id,
    o.customer_id,
    o.amount,
    o.order_date,
    o.updated_at

FROM {{ ref('stg_orders') }} o

{% if is_incremental() %}

WHERE o.updated_at >
(
    SELECT COALESCE(MAX(t.updated_at), '1900-01-01')
    FROM {{ this }} t
)

{% endif %}