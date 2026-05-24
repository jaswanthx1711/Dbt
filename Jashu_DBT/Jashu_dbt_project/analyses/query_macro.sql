select 
    {{ multiply("net_amount", 2) }} as double_net_amount
from 
    {{ ref ('bronze_sales')}}