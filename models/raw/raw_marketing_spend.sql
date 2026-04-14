{{ config(tags=['daily']) }}
select *
from {{ source('duckdb_sources', 'raw_marketing_spend') }}