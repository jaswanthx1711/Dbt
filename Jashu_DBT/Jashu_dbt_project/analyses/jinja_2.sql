{% set apples = ["apple1", "apple2", "apple3"] %}

{% for apple in apples %}
    {{
        apple
    }}
{%- endfor -%}