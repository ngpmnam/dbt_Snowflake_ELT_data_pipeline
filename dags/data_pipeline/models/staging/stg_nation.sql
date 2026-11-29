select
    n_nationkey as nation_key,
    n_name as name,
    n_regionkey as region_key
from {{ source('tpch', 'nation') }}