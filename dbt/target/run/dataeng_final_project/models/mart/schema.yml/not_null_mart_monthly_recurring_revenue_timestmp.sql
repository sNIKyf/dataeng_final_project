select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select timestmp
from "DE_final_project"."main"."mart_monthly_recurring_revenue"
where timestmp is null



      
    ) dbt_internal_test