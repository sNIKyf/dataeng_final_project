{{ config(tags=['hourly']) }}
select * from {{ source('duckdb_sources', 'raw_events') }}