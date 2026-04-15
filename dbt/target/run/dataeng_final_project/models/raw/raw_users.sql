
  
  create view "DE_final_project"."main"."raw_users__dbt_tmp" as (
    
select * from "DE_final_project"."main"."source_users"
  );
