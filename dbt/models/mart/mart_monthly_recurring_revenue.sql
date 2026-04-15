{{
  config(
    materialized='incremental',
    unique_key='timestmp',
    tags=['daily']
  )
}}

select
  cast(p.payment_timestamp as date) as timestmp,
  sum(p.amount_usd) as daily_rev,
  count(p.payment_id) as txn_vol
from {{ ref('stg_payments') }} p
where p.transaction_type in ('initial_purchase', 'renewal')

{% if is_incremental() %}
  and cast(p.payment_timestamp as date) > (select max(timestmp) from {{ this }})
{% endif %}

group by timestmp