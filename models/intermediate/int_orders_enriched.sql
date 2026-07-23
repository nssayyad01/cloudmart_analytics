with orders as (

    select * from {{ ref('stg_orders') }}

),

order_items as (

    select * from {{ ref('stg_order_items') }}

),

reviews as (

    select * from {{ ref('stg_order_reviews') }}

),

item_aggregates as (

    select
        order_id,
        sum(price)             as revenue,
        sum(freight_value)     as freight_revenue,
        sum(total_item_value)  as total_revenue,
        count(order_item_id)   as item_count

    from order_items
    group by order_id

),

review_aggregates as (

    select
        order_id,
        avg(review_score)      as avg_review_score

    from reviews
    group by order_id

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

        i.revenue,
        i.freight_revenue,
        i.total_revenue,
        i.item_count,

        r.avg_review_score

    from orders o
    left join item_aggregates i   on o.order_id = i.order_id
    left join review_aggregates r on o.order_id = r.order_id

)

select * from final