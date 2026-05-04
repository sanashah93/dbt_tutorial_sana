WITH sales AS
(
    SELECT
        sales_id,
        product_sk,
        customer_sk,
        {{ multiply('unit_price', 'quantity') }} as calculated_gross_amount,
        gross_amount,
        payment_method
    FROM
        {{ ref('bronze_sales') }}
),

products AS
(
    SELECT
        product_sk,
        category
    FROM
        {{ ref('bronze_product') }}
),

customer AS
(
    SELECT
        customer_sk,
        gender
    FROM
        {{ ref('bronze_customers') }}
),                          -- ← added comma here

joined_query_line_item AS (
    SELECT 
        sales.sales_id,
        sales.product_sk,
        sales.calculated_gross_amount,
        sales.payment_method,
        products.category,
        customer.gender
    FROM
        sales 
    JOIN
        products ON sales.product_sk = products.product_sk
    JOIN
        customer ON sales.customer_sk = customer.customer_sk
)

SELECT 
    category,
    gender,
    product_sk,
    calculated_gross_amount
FROM joined_query_line_item