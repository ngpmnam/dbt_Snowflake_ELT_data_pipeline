select
    r_regionkey as region_key,
    r_name as name
from {{ source('tpch', 'region') }}