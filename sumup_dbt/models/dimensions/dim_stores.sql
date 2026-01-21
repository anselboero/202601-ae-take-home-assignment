with stg_excel__stores as (
    select
        store_id,
        customer_id,
        name,
        address,
        city,
        country,
        type,
        created_at
    from {{ ref('stg_excel__stores') }}
),

dim_cities as (
    select
        city_id,
        city,
        country,
        country_code
    from {{ ref('dim_cities') }}
),

dim_store_types as (
    select
        store_type_id,
        type
    from {{ ref('dim_store_types') }}
),

joined as (
    select
        a.store_id,
        a.customer_id,
        a.name,
        a.address,
        b.city_id,
        c.store_type_id,
        a.created_at
    from stg_excel__stores a
    left join dim_cities b
        on a.city = b.city
        and a.country = b.country
    left join dim_store_types c
        on a.type = c.type
)

select *
from joined