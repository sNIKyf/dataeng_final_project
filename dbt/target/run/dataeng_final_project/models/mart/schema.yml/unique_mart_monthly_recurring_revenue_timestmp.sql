select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    

select
    timestmp as unique_field,
    count(*) as n_records

from "DE_final_project"."main"."mart_monthly_recurring_revenue"
where timestmp is not null
group by timestmp
having count(*) > 1



      
    ) dbt_internal_test