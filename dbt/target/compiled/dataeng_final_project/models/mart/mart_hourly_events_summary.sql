

select
  date_trunc('hour', cast(event_timestamp as timestamp)) as hr,
  count(*) as event_ct
from "DE_final_project"."main"."stg_events" e


  where cast(event_timestamp as timestamp) > (select max(hr) from "DE_final_project"."main"."mart_hourly_events_summary")


group by hr