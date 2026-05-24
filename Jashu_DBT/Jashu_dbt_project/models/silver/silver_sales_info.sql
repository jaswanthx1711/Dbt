with sales as (
    select
        sales_id as sales_id,
        gross_amount as gross_amount,
        date_sk as order_date,
        customer_sk as customer_id,
        product_sk as product_id,
        {{ multiply('gross_amount', 0.1) }} as tax_amount
    from {{ ref('bronze_sales') }}
),
customers as (
    select
        customer_sk as customer_id,
        gender
    from {{ ref('bronze_customer') }}
),
products as (
    select
        product_sk as product_id,
        category
    from {{ ref('bronze_products') }}
),
joined_query as (

select
    sales.sales_id,
    sales.order_date,
    sales.customer_id,
    sales.product_id,
    sales.gross_amount,
    products.category,
    customers.gender,
    sales.tax_amount
from sales
left join customers on sales.customer_id = customers.customer_id
left join products on sales.product_id = products.product_id

)
select 
    category,
    gender,
    sum(gross_amount) as total_gross_amount
from joined_query
group by 
    category,
    gender
order by
    total_gross_amount desc