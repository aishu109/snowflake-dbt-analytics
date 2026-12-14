select o.order_date, c.region, count(*) as paid_orders, sum(o.amount) as revenue
from {{ ref('fct_orders') }} o
join {{ ref('dim_customers') }} c on o.customer_id=c.customer_id
where o.status='paid'
group by o.order_date,c.region
