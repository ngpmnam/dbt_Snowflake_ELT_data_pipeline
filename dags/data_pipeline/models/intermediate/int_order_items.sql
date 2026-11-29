with orders as (
    select * from {{ ref('stg_orders') }}
),

line_items as (
    select * from {{ ref('stg_line_items') }}
),

joined as (
    select
        line_items.order_item_key,
        orders.order_key,
        orders.customer_key,
        line_items.part_key,
        line_items.supplier_key,
        line_items.extended_price,
        line_items.quantity,
        line_items.tax_rate,
        line_items.discount,
        orders.status,
        orders.order_date,
        orders.order_priority,
        {{ discounted_amount('line_items.extended_price', 'line_items.discount') }} as discount_amount,
        {{ taxed_amount('line_items.extended_price', 'line_items.discount', 'line_items.tax_rate') }} as tax_amount
    from orders
    inner join line_items
        using (order_key)
)

select
    order_item_key,
    order_key,
    customer_key,
    part_key,
    supplier_key,
    extended_price,
    quantity,
    discount,
    discount_amount,
    (extended_price - discount_amount)::decimal(16, 2) as net_sales_amount,
    tax_rate,
    tax_amount,
    (extended_price - discount_amount + tax_amount)::decimal(16, 2) as total_charge,
    status,
    order_date,
    order_priority
from joined