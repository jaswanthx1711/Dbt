{%- set apples = ["Gala", "Fuji", "Honeycrisp", "Red Delicious"] -%}

{% for apple in apples %}
    {% if apple != "Gala" %}
        {{ apple }}
    {% else %}
        {{ apple }} is my favorite apple!
    {% endif %}
    
{% endfor %}