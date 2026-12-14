with expected as (
  select coalesce(sum(amount),0) total, count(*) n
  from {{ ref('fct_orders') }} where status='paid'
), actual as (
  select coalesce(sum(revenue),0) total, coalesce(sum(paid_orders),0) n from {{ ref('daily_revenue') }}
)
select * from expected cross join actual
where expected.total <> actual.total or expected.n <> actual.n
