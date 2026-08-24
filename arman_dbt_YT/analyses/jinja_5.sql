{# This is a comment #}
{# We are selecting all columns #}

{% set inc_load = 1 %}
{% set last_load = 3 %}

SELECT 
    *
FROM 
    {{ ref("bronze_sales") }}

{% if inc_load == 1 %}

WHERE date_sk > {{ last_load }}

{% endif %}