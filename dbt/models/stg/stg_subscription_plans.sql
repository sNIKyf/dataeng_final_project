{{ config(tags=['daily']) }}

select 
  cast(plan_id as integer) as plan_id, 
  plan_name, 
  cast(monthly_price_usd as decimal(10, 2)) as monthly_price_usd, 
  billing_cycle
from {{ ref('seed_subscription_plans') }}