
  
  create view "DE_final_project"."main"."stg_subscriptions__dbt_tmp" as (
    

select 
  cast(subscription_id as integer) as subscription_id, 
  cast(user_id as integer) as user_id, 
  cast(plan_id as integer) as plan_id, 
  status, 
  cast(start_date as date) as start_date, 
  cast(canceled_at as date) as canceled_at
from "DE_final_project"."main"."raw_subscriptions"
  );
