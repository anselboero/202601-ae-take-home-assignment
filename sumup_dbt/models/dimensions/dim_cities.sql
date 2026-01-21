with cities_mapping as (
    select
        city_id,
        city,
        country,
        country_code
    from {{ ref('cities_mapping') }}
)

select *
from cities_mapping