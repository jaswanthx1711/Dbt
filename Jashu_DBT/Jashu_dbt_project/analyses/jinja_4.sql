{% set inc_flag= 1 %}
{% set last_flag= 3%}
{% set col_name = ["date_sk", "net_amount", "sales_id"] %}

select 
    {% for i in col_name %}
        {{ i }}
    {%- if not loop.last %} , {% endif %}
    {% endfor %}
from 
    {{ ref ('bronze_sales')}}
{%if inc_flag ==1 %}

    where date_sk >{{ last_flag }}
{% endif %}