
  
  create view "DE_final_project"."main"."stg_subscription_plans__dbt_tmp" as (
    

select 
  cast(plan_id as integer) as plan_id, 
  plan_name, 
  cast(monthly_price_usd as decimal(10, 2)) as monthly_price_usd, 
  billing_cycle
from "DE_final_project"."main"."seed_subscription_plans"
  );
