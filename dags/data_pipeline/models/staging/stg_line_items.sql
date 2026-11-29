select 
    {{
        dbt_utils.generate_surrogate_key([
            'l_orderkey',
            'l_linenumber'
        ])
    }} as order_item_key,
    l_orderkey as order_key,
    l_partkey as part_key,
    l_suppkey as supplier_key,
    l_quantity::integer as quantity,
    l_extendedprice::numeric as extended_price,
    l_discount::numeric as discount,
    l_tax::numeric as tax_rate
from {{ source('tpch', 'lineitem') }}

