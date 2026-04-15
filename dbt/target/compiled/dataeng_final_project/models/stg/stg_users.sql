

select 
  cast(user_id as integer) as user_id,
  email,
  cast(signup_timestamp as timestamp) as signup_timestamp,
  country_code
from "DE_final_project"."main"."raw_users"