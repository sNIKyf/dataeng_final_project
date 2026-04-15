

select
  s.status as status,
  count(s.subscription_id) as subs_count
from "DE_final_project"."main"."stg_subscriptions" s
group by status