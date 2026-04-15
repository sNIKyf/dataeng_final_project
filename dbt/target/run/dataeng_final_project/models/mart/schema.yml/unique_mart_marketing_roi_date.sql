select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    

select
    date as unique_field,
    count(*) as n_records

from "DE_final_project"."main"."mart_marketing_roi"
where date is not null
group by date
having count(*) > 1



      
    ) dbt_internal_test