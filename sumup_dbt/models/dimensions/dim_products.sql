-- products are unique by customer id and SKU

with stg_excel__transactions as (
    select
        device_id,
        product,
        product_sku,
        category,
        created_at
    from {{ ref('stg_excel__transactions') }}
),

stg_excel__devices as (
    select
        device_id,
        store_id
    from {{ ref('stg_excel__devices') }}
),

stg_excel__stores as (
    select
        store_id,
        customer_id
    from {{ ref('stg_excel__stores') }}
),

joined as (
    select
        a.product_sku,
        a.product,
        a.category
    from stg_excel__transactions a
    left join stg_excel__devices b
        on a.device_id = b.device_id
    left join stg_excel__stores c
        on b.store_id = c.store_id
    qualify row_number() over (partition by a.product_sku order by a.created_at) = 1
)

select *
from joined