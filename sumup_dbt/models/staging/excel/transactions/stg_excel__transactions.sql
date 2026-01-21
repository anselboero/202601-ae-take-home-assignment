with source as (
    select
        id,
        device_id,
        product_name,
        product_sku::VARCHAR as product_sku,
        category_name,
        amount,
        status,
        card_number,
        cvv,
        created_at,
        happened_at
    from {{ source('raw_transactions', 'transactions') }}
),

cleaned as (
    select
        cast(id as integer) as id,
        cast(device_id as integer) as device_id,
        product_name,
        case 
            when product_sku ~ '^[0-9.E+]+$' then printf('%.0f', product_sku::double)
        else product_sku
        end as product_sku,
        category_name,
        'EUR' as currency,
        cast(amount as double) as amount,
        status,
        case 
            when card_number ~ '^[0-9.E+]+$' then printf('%.0f', card_number::double)
        else card_number
        end as card_number,
        cast(cvv as integer) as cvv,
        to_timestamp((created_at::DOUBLE - 25569) * 86400) as created_at,
        to_timestamp((happened_at::DOUBLE - 25569) * 86400) as happened_at,
    from source
),

renamed as (
    select
        id as transaction_id,
        device_id,
        product_name as product,
        product_sku,
        category_name as category,
        currency,
        amount,
        status,
        card_number,
        cvv,
        created_at,
        happened_at as completed_at
    from cleaned
)

select
    *
from renamed