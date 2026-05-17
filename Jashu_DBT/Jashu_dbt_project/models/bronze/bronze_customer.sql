select * from {{ source('jashu_dbt', 'dim_customer') }}
