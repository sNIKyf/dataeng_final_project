{{
  config(
    materialized='incremental',
    unique_key='hr',
    tags=['hourly']
  )
}}

select
  date_trunc('hour', cast(event_timestamp as timestamp)) as hr,
  count(*) as event_ct
from {{ ref('stg_events') }} e

{% if is_incremental() %}
  where cast(event_timestamp as timestamp) > (select max(hr) from {{ this }})
{% endif %}

group by hr