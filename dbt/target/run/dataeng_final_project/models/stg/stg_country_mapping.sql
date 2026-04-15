
  
  create view "DE_final_project"."main"."stg_country_mapping__dbt_tmp" as (
    

select 
  country_code, 
  country_name, 
  region
from "DE_final_project"."main"."seed_country_mapping"
  );
