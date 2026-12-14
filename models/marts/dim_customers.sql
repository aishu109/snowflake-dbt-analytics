select customer_id, region from {{ ref('stg_customers') }}
