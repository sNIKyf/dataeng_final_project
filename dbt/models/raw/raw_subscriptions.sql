{{ config(tags=['daily']) }}
select * from {{ source('duckdb_sources', 'source_subscriptions') }}