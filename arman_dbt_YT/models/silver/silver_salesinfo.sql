With sales AS (
    SELECT 
        sales_id,
        product_sk,
        customer_sk,
        {{ multiply('unit_price', 'quantity') }} AS calculated_gross_amount,
        ROUND(unit_price * quantity, 2) AS rounded_gross_amount,
        gross_amount,
        payment_method
    FROM {{ ref("bronze_sales") }}
),
products AS (
    SELECT 
        product_sk,
        product_name,
        category
    FROM {{ ref("bronze_product") }}
),
customers AS (
    SELECT 
        customer_sk,
        first_name,
        last_name,
        gender
    FROM {{ ref("bronze_customer") }}
),
joined_query AS (
    SELECT 
        s.sales_id,
        p.product_name,
        p.category,
        c.first_name,
        c.last_name,
        c.gender,
        s.gross_amount,
        s.rounded_gross_amount,
        s.calculated_gross_amount,
        s.payment_method
    FROM 
        sales s
    JOIN 
        products p ON s.product_sk = p.product_sk
    JOIN 
        customers c ON s.customer_sk = c.customer_sk
)

{# Question #}
{# WAQ to get the result as which category performed well gender wise #}
SELECT 
    category,
    gender,
    SUM(gross_amount) AS total_sales
FROM 
    joined_query
GROUP BY 
    category,
    gender
ORDER BY 
    total_sales desc,
    gender