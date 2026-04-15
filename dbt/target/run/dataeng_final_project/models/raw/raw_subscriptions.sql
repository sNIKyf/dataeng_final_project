
  
  create view "DE_final_project"."main"."raw_subscriptions__dbt_tmp" as (
    
select * from "DE_final_project"."main"."source_subscriptions"
  );
