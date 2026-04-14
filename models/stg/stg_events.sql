{{ config(tags=['hourly']) }}

select 
  event_id, 
  cast(user_id as integer) as user_id, 
  event_name, 
  cast(event_timestamp as timestamp) as event_timestamp, 
  device
from {{ ref('raw_events_model') }}