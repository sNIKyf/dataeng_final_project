select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select date
from "DE_final_project"."main"."mart_marketing_roi"
where date is null



      
    ) dbt_internal_test