{{
  config(
    materialized='incremental',
    unique_key='activity_date',
    tags=['daily']
  )
}}

select
  cast(event_timestamp as date) as activity_date,
  count(distinct user_id) as dau
from {{ ref('stg_events') }}

{% if is_incremental() %}
  where cast(event_timestamp as date) > (select max(activity_date) from {{ this }})
{% endif %}

group by activity_date