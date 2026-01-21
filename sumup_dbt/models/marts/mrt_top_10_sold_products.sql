-- top 10 sold products (by SKU)

with sold_products as (
    select
        product_sku,
        count(*) as total_sold_quantity,
        rank() over (order by count(*) desc) as rank
    from {{ ref('fct_transactions') }}
    where status = 'accepted'
    group by product_sku
),

dim_products as (
    select
        product_sku,
        product,
        category
    from {{ ref('dim_products') }}
)

select
    a.product_sku,
    b.product,
    b.category,
    a.total_sold_quantity,
    a.rank
from sold_products a
left join dim_products b
    on a.product_sku = b.product_sku
where a.rank <= 10
order by a.rank