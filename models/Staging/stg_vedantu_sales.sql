{{ config(materialized='table') }}

with raw as (
  select * from {{ source('raw', 'vedantu_sales_raw') }}
)

select
  CAST(order_id AS INTEGER)            as order_id,
  CAST(order_date AS DATE)             as order_date,  -- portable replacement for to_date(..., 'YYYY-MM-DD')
  student_id,
  course_id,
  course_name,
  CAST(list_price AS NUMERIC)          as list_price,
  CAST(discount_pct AS NUMERIC)        as discount_pct,
  CAST(discount_amount AS NUMERIC)     as discount_amount,
  CAST(final_price AS NUMERIC)         as final_price,
  region,
  channel,
  lead_source,
  sales_rep,
  payment_method,
  enrollment_status,
  CAST(refund_flag AS INTEGER)         as refund_flag,
  coupon_code,
  cohort,
  CAST(subscription_months AS INTEGER) as subscription_months,
  CAST(units AS INTEGER)               as units,
  CAST(year AS INTEGER)                as year,
  CAST(month AS INTEGER)               as month
from raw