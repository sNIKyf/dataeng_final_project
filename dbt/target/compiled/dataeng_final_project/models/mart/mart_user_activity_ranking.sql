

select
  user_id,
  event_name,
  count(event_id) as num_events,
  rank() over (partition by event_name order by count(event_id) desc) as rnk
from "DE_final_project"."main"."stg_events"


  where event_timestamp > ( select max(event_timestamp) from "DE_final_project"."main"."stg_events" )


group by user_id, event_name