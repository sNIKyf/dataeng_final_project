
  
  create view "DE_final_project"."main"."stg_marketing_spend__dbt_tmp" as (
    

select 
  cast(date as date) as date, 
  platform, 
  cast(spend_usd as numeric) as spend_u, 
  cast(clicks as integer) as clicks, 
  cast(impressions as integer) as impressions
from "DE_final_project"."main"."raw_marketing_spend"
  );
