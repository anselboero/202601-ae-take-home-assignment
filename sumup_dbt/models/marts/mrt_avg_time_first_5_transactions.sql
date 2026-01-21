-- Average time for a store to perform its first 5 transactions
-- CTE to get the first 5 transactions per store

-- time when fifth transaction was completed
with first_5_transactions as (
    select
        store_id,
        completed_at as fifth_txn_completed_at
    from {{ ref('fct_transactions') }}
    where status = 'accepted'
    qualify row_number() over (partition by store_id order by completed_at asc) = 5
),

-- getting the store creation date from dim_stores
store_creation as (
    select
        store_id,
        created_at as store_created_at
    from {{ ref('dim_stores') }}
)
select
    avg(date_diff('days', b.store_created_at, a.fifth_txn_completed_at)) as avg_time_first_5_txn_days
from first_5_transactions a
join store_creation b
    on a.store_id = b.store_id
