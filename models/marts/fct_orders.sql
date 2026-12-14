{{ config(materialized='incremental', unique_key='order_id', incremental_strategy='merge') }}
-- Compare every source key so late updates are not missed by a global watermark.
select s.*
from {{ ref('stg_orders') }} s
{% if is_incremental() %}
left join {{ this }} t on s.order_id=t.order_id
where t.order_id is null or s.updated_at > t.updated_at
{% endif %}
