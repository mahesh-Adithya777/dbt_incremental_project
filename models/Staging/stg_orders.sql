{{ config(materialized='view') }}

SELECT
    order_id,
    customer_id,
    amount,
    order_date,
    updated_at
FROM {{ source('raw','orders') }}