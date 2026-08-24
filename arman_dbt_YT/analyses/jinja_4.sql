{% set apples = ["Gala", "Red Delicious", "Fuji", "McIntosh", "Honeycrisp"] %}

{% for apple in apples %}
    
    {% if apple != "McIntosh" %}
        
        {{ apple }}
        
    {% else %}
        
        {{ apple }} is not a good apple.

    {% endif %}

{% endfor %}