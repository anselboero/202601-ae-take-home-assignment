-- Percentage of transactions per device type

with transactions_by_device as (
    select
        b.type_id as device_type_id,
        count(*) as transaction_count
    from {{ ref('stg_excel__transactions') }} a
    join {{ ref('dim_devices') }} b
        on a.device_id = b.device_id
    group by 
        b.type_id
), 

total_transactions as (
    select
        sum(transaction_count) as total_count
    from transactions_by_device
)

select
    a.device_type_id,
    a.transaction_count,
    round((a.transaction_count / b.total_count) * 100, 2) as percentage_of_total_transactions
from transactions_by_device a
cross join total_transactions b
order by a.device_type_id   