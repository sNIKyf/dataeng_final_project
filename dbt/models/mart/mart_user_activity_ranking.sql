{{
  config(
    materialized='incremental',
    unique_key=['user_id', 'event_name'],
    tags=['hourly']
  )
}}

select
  user_id,
  event_name,
  count(event_id) as num_events,
  rank() over (partition by event_name order by count(event_id) desc) as rnk
from {{ ref('stg_events') }}

{% if is_incremental() %}
  where event_timestamp > ( select max(event_timestamp) from {{ ref('stg_events') }} )
{% endif %}

group by user_id, event_name