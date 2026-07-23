with orders_enriched as (

    select * from {{ ref('int_orders_enriched') }}

),

payments as (

    select * from {{ ref('stg_order_payments') }}
    where payment_sequential = 1

),

final as (

    select
        o.order_id,
        o.customer_id,
        o.order_status,
        o.purchased_at,
        o.approved_at,
        o.shipped_at,
        o.delivered_at,
        o.estimated_delivery_at,
        o.delivery_days,
        o.is_on_time,
        o.revenue,
        o.freight_revenue,
        o.total_revenue,
        o.item_count,
        o.avg_review_score,
        p.payment_type,
        p.payment_installments,
        p.payment_value

    from orders_enriched o
    left join payments p
        on o.order_id = p.order_id

)

select * from final