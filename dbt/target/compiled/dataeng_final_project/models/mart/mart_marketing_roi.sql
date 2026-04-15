

with
spend as (
  select
    date, sum(spend_u) as tot_spend
  from "DE_final_project"."main"."stg_marketing_spend"

  
    where date > (select max(date) from "DE_final_project"."main"."mart_marketing_roi")
  

  group by date
),
rev as (
  select timestmp, sum(daily_rev) as rev
  from "DE_final_project"."main"."mart_monthly_recurring_revenue"

  
    where timestmp > (select max(date) from "DE_final_project"."main"."mart_marketing_roi")
  

  group by timestmp
)
select
  s.date,
  s.tot_spend,
  r.rev,
  (r.rev - s.tot_spend) as profit
from spend s left join rev r on s.date = r.timestmp