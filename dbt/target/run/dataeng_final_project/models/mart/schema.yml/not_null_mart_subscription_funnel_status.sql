select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select status
from "DE_final_project"."main"."mart_subscription_funnel"
where status is null



      
    ) dbt_internal_test