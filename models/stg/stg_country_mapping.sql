{{ config(tags=['daily']) }}

select 
  country_code, 
  country_name, 
  region
from {{ ref('seed_country_mapping') }}