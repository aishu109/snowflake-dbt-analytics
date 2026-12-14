select order_id, updated_at
from {{ ref('raw_orders') }}
group by order_id,updated_at
having count(*) > 1
