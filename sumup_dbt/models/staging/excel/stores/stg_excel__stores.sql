with source as (
    select
        id,
        name,
        address,
        city,
        country,	
        created_at,
        typology,	
        customer_id
    from {{ source('raw_stores', 'stores') }}
),


renamed as (
    select
        id as store_id,
        customer_id,
        name,
        address,
        city,
        country,
        typology as type,
        created_at
    from source
)

select
    *
from renamed