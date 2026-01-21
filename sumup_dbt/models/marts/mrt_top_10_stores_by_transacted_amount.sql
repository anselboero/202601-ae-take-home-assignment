-- TOP 10 stores by transacted amount

with top_stores_by_amount as (
    select
        store_id,
        sum(amount) as total_transacted_amount,
        -- rank stores by total transacted amount
        rank() over (order by sum(amount) desc) as rank
    from {{ ref('fct_transactions') }}
    where status = 'accepted'
    group by store_id   
)

select
    a.store_id,
    b.name,
    a.total_transacted_amount,
    a.rank
from top_stores_by_amount a
left join {{ ref('dim_stores') }} b
    on a.store_id = b.store_id
where a.rank <= 10
order by a.rank