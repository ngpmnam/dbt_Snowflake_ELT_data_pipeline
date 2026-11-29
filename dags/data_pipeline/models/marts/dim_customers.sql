select
    customer_key,
    customers.name,
    nations.name as nation,
    regions.name as region,
    address,
    phone_number,
    market_segment
from 
    {{ ref('stg_customer') }} as customers
join
    {{ ref('stg_nation') }} as nations
using(nation_key)
join
    {{ ref('stg_region') }} as regions
using(region_key)