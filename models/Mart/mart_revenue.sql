{{ config(materialized='table') }}

with sales as (
  select * from {{ ref('stg_vedantu_sales') }}
  where enrollment_status = 'enrolled'
)

select
  year,
  month,
  region,
  channel,
  sum(final_price) as revenue,
  count(distinct student_id) as unique_students,
  sum(units) as total_units,
  sum(case when refund_flag = 1 then 1 else 0 end) as total_refunds
from sales
group by 1,2,3,4
order by year, month