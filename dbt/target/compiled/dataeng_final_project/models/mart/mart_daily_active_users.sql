

select
  cast(event_timestamp as date) as activity_date,
  count(distinct user_id) as dau
from "DE_final_project"."main"."stg_events"


  where cast(event_timestamp as date) > (select max(activity_date) from "DE_final_project"."main"."mart_daily_active_users")


group by activity_date