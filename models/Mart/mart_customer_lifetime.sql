{{ config(materialized='table') }}

with purchases as (
  select student_id, min(order_date) as first_purchase, sum(final_price) as total_spend, count(order_id) as orders
  from {{ ref('stg_vedantu_sales') }}
  where enrollment_status = 'enrolled'
  group by student_id
)

select
  student_id,
  first_purchase,
  total_spend,
  orders,
  case when orders > 1 then 'Repeat' else 'One-time' end as customer_type
from purchases