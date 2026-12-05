select *
from {{ ref('fct_order_items') }}
where
    tax_amount < 0
    