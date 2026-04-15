
    
    

with all_values as (

    select
        status as value_field,
        count(*) as n_records

    from "DE_final_project"."main"."mart_subscription_funnel"
    group by status

)

select *
from all_values
where value_field not in (
    'active','canceled'
)


