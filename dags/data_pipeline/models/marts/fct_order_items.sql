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
    net_sales_amount,
    tax_rate,
    tax_amount,
    total_charge,
    status,
    order_date,
    order_priority
from {{ ref('int_order_items') }}