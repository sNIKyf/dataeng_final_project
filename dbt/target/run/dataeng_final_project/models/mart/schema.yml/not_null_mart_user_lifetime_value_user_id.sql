select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select user_id
from "DE_final_project"."main"."mart_user_lifetime_value"
where user_id is null



      
    ) dbt_internal_test