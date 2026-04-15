
  
  create view "DE_final_project"."main"."raw_marketing_spend__dbt_tmp" as (
    
select *
from "DE_final_project"."main"."source_marketing_spend"
  );
