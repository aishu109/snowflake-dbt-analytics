select trim(customer_id) as customer_id, trim(region) as region from {{ ref('raw_customers') }}
