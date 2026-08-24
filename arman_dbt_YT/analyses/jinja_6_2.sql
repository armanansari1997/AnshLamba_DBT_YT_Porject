{# This is a comment #}
{# We are selecting few columns only #}

{% set inc_load = 1 %}
{% set last_load = 3 %}

{% set columns = ["sales_id", "date_sk", "gross_amount"] %}

SELECT 
    {% for column in columns %}
        {% if not loop.last %} 
        
            {{ column }},

        {% else %}

            {{ column }}
            
        {% endif %}

    {% endfor %}
FROM 
    {{ ref("bronze_sales") }}

{% if inc_load == 1 %}

WHERE date_sk > {{ last_load }}

{% endif %}