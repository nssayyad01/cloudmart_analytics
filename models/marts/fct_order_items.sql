with order_items as (

    select * from {{ ref('stg_order_items') }}

),

orders as (

    select * from {{ ref('stg_orders') }}

),

products as (

    select * from {{ ref('int_products_translated') }}

),

sellers as (

    select * from {{ ref('stg_sellers') }}

),

final as (

    select
        oi.order_id,
        oi.order_item_id,
        oi.product_id,
        oi.seller_id,
        o.customer_id,
        o.purchased_at,
        o.order_status,
        oi.price,
        oi.freight_value,
        oi.total_item_value,
        p.category                as product_category,
        s.city                    as seller_city,
        s.state                   as seller_state

    from order_items oi
    inner join orders o     on oi.order_id = o.order_id
    left join products p    on oi.product_id = p.product_id
    left join sellers s     on oi.seller_id = s.seller_id

)

select * from final