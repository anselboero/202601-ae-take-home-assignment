with store_types_mapping as (
    select
        store_type_id,
        type
    from {{ ref('store_types_mapping') }}
)

select
    *
from store_types_mapping