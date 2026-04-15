{{
  config(
    materialized='incremental',
    unique_key='user_id',
    tags=['daily']
  )
}}

select
  u.user_id as user_id,
  min(u.signup_timestamp) as signup_time,
  sum(p.amount_usd) as total_ltv
from {{ ref('stg_users') }} u
join {{ ref('stg_payments') }} p on u.user_id = p.user_id

{% if is_incremental() %}
  where u.user_id in (
    select distinct user_id
    from {{ ref('stg_payments') }}
    where cast(payment_timestamp as date) > (select max(cast(signup_time as date)) from {{ this }})
  )
{% endif %}

group by u.user_id