

select
  cast(p.payment_timestamp as date) as timestmp,
  sum(p.amount_usd) as daily_rev,
  count(p.payment_id) as txn_vol
from "DE_final_project"."main"."stg_payments" p
where p.transaction_type in ('initial_purchase', 'renewal')


  and cast(p.payment_timestamp as date) > (select max(timestmp) from "DE_final_project"."main"."mart_monthly_recurring_revenue")


group by timestmp