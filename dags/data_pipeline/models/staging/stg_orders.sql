select 
    o_orderkey as order_key,
    o_custkey as customer_key,
    case
        when o_orderstatus = 'F' then 'Fulfilled'
        when o_orderstatus = 'O' then 'Open'
        when o_orderstatus = 'P' then 'Partially Fulfilled'
    end as status,
    o_orderdate::date as order_date,
    o_orderpriority::varchar as order_priority
from {{ source('tpch', 'orders') }}

