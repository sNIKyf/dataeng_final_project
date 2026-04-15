{{
  config(
    materialized='incremental',
    unique_key='status',
    tags=['daily']
  )
}}

select
  s.status as status,
  count(s.subscription_id) as subs_count
from {{ ref('stg_subscriptions') }} s
group by status