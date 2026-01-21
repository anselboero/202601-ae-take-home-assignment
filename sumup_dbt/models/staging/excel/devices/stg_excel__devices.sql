with source as (
    select
        id,
        type,
        store_id
    from {{ source('raw_devices', 'devices') }}
),

renamed as (
    select
        id as device_id,
        type as type_id,
        store_id
    from source
)

select
    *
from renamed