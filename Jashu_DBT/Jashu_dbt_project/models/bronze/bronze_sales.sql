
{{ config(materialized = 'view') }}
select * from {{ source('jashu_dbt', 'fact_sales') }}
