{{config(materialized='view')}}

select 
customer_id,
upper(customer_name) as customer_name,
country,
updated_at
from {{source('raw','customers')}}
