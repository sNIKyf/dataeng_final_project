

select
  transaction_type, sum(amount_usd) as amount
from "DE_final_project"."main"."stg_payments"
group by transaction_type