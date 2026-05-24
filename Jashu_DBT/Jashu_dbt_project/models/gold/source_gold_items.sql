with dedup_query as (
select * ,
row_number() over (partition by id order by updated desc) as deduplication_id
from {{ source('jashu_dbt', 'items') }}

)
select 
id,
name,
category,
updated
from dedup_query
where deduplication_id = 1