
  
  create view "DE_final_project"."main"."stg_payments__dbt_tmp" as (
    

select
  cast(payment_id as integer) as payment_id,
  cast(user_id as integer) as user_id,
  cast(amount_usd as decimal(10, 2)) as amount_usd,
  cast(payment_timestamp as timestamp) as payment_timestamp,
  transaction_type
from "DE_final_project"."main"."raw_payments"
  );
