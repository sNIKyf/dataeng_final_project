{{
  config(
    materialized='incremental',
    unique_key='date',
    tags=['daily']
  )
}}

with
spend as (
  select
    date, sum(spend_u) as tot_spend
  from {{ ref('stg_marketing_spend') }}

  {% if is_incremental() %}
    where date > (select max(date) from {{ this }})
  {% endif %}

  group by date
),
rev as (
  select timestmp, sum(daily_rev) as rev
  from {{ ref('mart_monthly_recurring_revenue') }}

  {% if is_incremental() %}
    where timestmp > (select max(date) from {{ this }})
  {% endif %}

  group by timestmp
)
select
  s.date,
  s.tot_spend,
  r.rev,
  (r.rev - s.tot_spend) as profit
from spend s left join rev r on s.date = r.timestmp