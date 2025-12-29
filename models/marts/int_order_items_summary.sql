select
    order_key,
    sum(extended_price) as gross_item_revenue,
    sum(item_discount_amount) as total_item_discount
from
    {{ ref('int_order_items') }}
group by
    order_key