with stg_excel__transactions as (
    select 
        transaction_id,
        device_id,
        product_sku,
        currency,
        amount,
        status,
        created_at,
        completed_at
    from {{ ref('stg_excel__transactions') }}
),

-- used to retrieve store_id via device_id
dim_devices as (
    select device_id, store_id
    from {{ ref('dim_devices') }}
)

select
    a.transaction_id,
    a.device_id,
    b.store_id,
    a.product_sku,
    a.currency,
    a.amount,
    a.status,
    a.created_at,
    a.completed_at
from stg_excel__transactions a 
left join dim_devices b
    on a.device_id = b.device_id