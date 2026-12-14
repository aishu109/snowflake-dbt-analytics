with typed as (
    select trim(order_id) as order_id, trim(customer_id) as customer_id,
        cast(order_date as date) as order_date, cast(amount as decimal(18,2)) as amount,
        lower(trim(status)) as status, cast(updated_at as timestamp) as updated_at
    from {{ ref('raw_orders') }}
), ranked as (
    select *, row_number() over(partition by order_id order by updated_at desc, customer_id desc, order_date desc, amount desc, status desc) as rn
    from typed
)
select order_id, customer_id, order_date, amount, status, updated_at
from ranked where rn = 1
