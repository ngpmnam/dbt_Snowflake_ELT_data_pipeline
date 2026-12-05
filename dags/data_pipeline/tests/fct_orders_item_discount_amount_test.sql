select *
from {{ ref('fct_order_items') }}
where
    net_sales_amount > extended_price