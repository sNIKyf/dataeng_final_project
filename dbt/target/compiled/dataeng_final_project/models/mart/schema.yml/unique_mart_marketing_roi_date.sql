
    
    

select
    date as unique_field,
    count(*) as n_records

from "DE_final_project"."main"."mart_marketing_roi"
where date is not null
group by date
having count(*) > 1


