select
    p_partkey as part_key,
    p_name as name,
    p_mfgr as manufacturer,
    p_brand as brand
from {{ source('tpch', 'part') }}