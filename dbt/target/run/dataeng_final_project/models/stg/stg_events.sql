
  
  create view "DE_final_project"."main"."stg_events__dbt_tmp" as (
    

select 
  event_id, 
  cast(user_id as integer) as user_id, 
  event_name, 
  cast(event_timestamp as timestamp) as event_timestamp, 
  device
from "DE_final_project"."main"."raw_events_model"
  );
