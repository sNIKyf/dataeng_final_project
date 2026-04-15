{{
  config(
    materialized='incremental',
    unique_key='transaction_type',
    tags=['daily']
  )
}}

select
  transaction_type, sum(amount_usd) as amount
from {{ ref('stg_payments') }}
group by transaction_type