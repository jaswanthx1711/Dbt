with returns as (
    select
        sales_id,
        product_sk as product_id,
        return_reason,
        refund_amount,
        date_sk as return_date
    from {{ ref('bronze_returns') }}
),
products as (
    select 
        product_sk as product_id,
        category
    from {{ ref('bronze_products') }}
),
sales as (
    select
        sales_id,
        product_sk as product_id,
        gross_amount,
        customer_sk as customer_id
    from {{ ref('bronze_sales') }}
),
customers as (
    select
        customer_sk as customer_id,
        gender
    from {{ ref('bronze_customer') }}
),
joined_query as (
select
    returns.sales_id,
    returns.return_date,
    returns.return_reason,
    products.category,
    customers.gender,
    returns.refund_amount
from returns
join sales on returns.sales_id = sales.sales_id
join products on sales.product_id = products.product_id
join customers on sales.customer_id = customers.customer_id
)
select 
    category,
    gender,
    sum(refund_amount) as refund_amount
from joined_query
group by 
    category,
    gender
order by
    refund_amount desc
