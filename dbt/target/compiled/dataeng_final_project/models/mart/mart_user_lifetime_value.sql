

select
  u.user_id as user_id,
  min(u.signup_timestamp) as signup_time,
  sum(p.amount_usd) as total_ltv
from "DE_final_project"."main"."stg_users" u
join "DE_final_project"."main"."stg_payments" p on u.user_id = p.user_id


  where u.user_id in (
    select distinct user_id
    from "DE_final_project"."main"."stg_payments"
    where cast(payment_timestamp as date) > (select max(cast(signup_time as date)) from "DE_final_project"."main"."mart_user_lifetime_value")
  )


group by u.user_id