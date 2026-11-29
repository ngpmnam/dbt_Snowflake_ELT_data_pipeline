select
    part_key,
    name,
    manufacturer,
    brand
from {{ ref('stg_part') }} as parts