with stg_excel__devices as (
    select
        device_id,
        type_id,
        store_id
    from {{ ref('stg_excel__devices') }}
)

select *
from stg_excel__devices