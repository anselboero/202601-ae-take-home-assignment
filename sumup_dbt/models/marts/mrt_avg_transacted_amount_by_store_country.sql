-- Average transacted amount per store typology and country
with avg_amount as (
    select
        c.type as store_type,
        d.country,
        avg(a.amount) as avg_transacted_amount
    from {{ ref('fct_transactions') }} a
    join {{ ref('dim_stores') }} b
        on a.store_id = b.store_id
    join {{ ref('dim_store_types') }} c
        on b.store_type_id = c.store_type_id
    join {{ ref('dim_cities') }} d
        on b.city_id = d.city_id
    where a.status = 'accepted'
    group by 
        c.type,
        d.country
)

select
    store_type,
    country,
    avg_transacted_amount
from avg_amount
order by store_type, country