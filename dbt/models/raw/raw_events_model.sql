{{ config(tags=['hourly']) }}
select * from {{ source('duckdb_sources', 'source_events') }}